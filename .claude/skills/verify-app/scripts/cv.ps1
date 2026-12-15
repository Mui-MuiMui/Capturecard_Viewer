# Capturecard_Viewer を動作確認のために起動・操作・観測・後片付けする補助。
# 使い方は ../SKILL.md。PowerShell 7（pwsh）で動かす。
#
#   pwsh -File cv.ps1 launch  -RunDir <絶対パス> [-Devices 1] [-Scenario <..>] [-LogLevel debug] [-ConfigToml <ファイル>]
#   pwsh -File cv.ps1 doctor  -RunDir <..>
#   pwsh -File cv.ps1 key     -RunDir <..> -Chord <ホットキー名 | Ctrl+Alt+Shift+F7 などの文字列>
#   pwsh -File cv.ps1 click   -RunDir <..> [-Right] [-Double] [-X 0.5] [-Y 0.5]
#   pwsh -File cv.ps1 ui      -RunDir <..> [-Name <要素名>] [-Invoke]
#   pwsh -File cv.ps1 capture -RunDir <..> -Name <名前>
#   pwsh -File cv.ps1 log     -RunDir <..> [-Pattern <正規表現>] [-Tail 40]
#   pwsh -File cv.ps1 wait    -RunDir <..> -Pattern <正規表現> [-TimeoutSec 20] [-FromStart]
#   pwsh -File cv.ps1 stop    -RunDir <..>
#
# RunDir の中身:
#   config\     設定ファイルとログ（CAPTURECARD_VIEWER_CONFIG_DIR）。stop で消す
#   evidence\   スクリーンショット・録画・ウィンドウの画像・ログの写し。stop でも消さない
#   pid         起動したプロセスの ID。stop はこの ID だけを止める
#   cursor      wait が読み始めるログの行（アプリ本体の行の何行目か）。操作と wait が進める

param(
    [Parameter(Mandatory, Position = 0)]
    [ValidateSet('launch', 'doctor', 'key', 'click', 'ui', 'capture', 'log', 'wait', 'stop')]
    [string]$Command,
    [Parameter(Mandatory)][string]$RunDir,
    [int]$Devices = 1,
    [string]$Scenario = '',
    [string]$LogLevel = 'info',
    [string]$ConfigToml = '',
    [string]$Chord = '',
    [switch]$Right,
    [switch]$Double,
    [double]$X = 0.5,
    [double]$Y = 0.5,
    [string]$Name = '',
    [switch]$Invoke,
    [string]$Pattern = '',
    [int]$Tail = 40,
    [int]$TimeoutSec = 20,
    [switch]$FromStart
)

$ErrorActionPreference = 'Stop'

if (-not [System.IO.Path]::IsPathFullyQualified($RunDir)) {
    throw "RunDir は絶対パスで渡す（相対パスだとアプリが %AppData% の設定へ倒れる）: $RunDir"
}

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..')).Path
$Exe = Join-Path $RepoRoot 'target\release\capturecard_viewer.exe'
$ConfigDir = Join-Path $RunDir 'config'
$EvidenceDir = Join-Path $RunDir 'evidence'
$PidFile = Join-Path $RunDir 'pid'
$CursorFile = Join-Path $RunDir 'cursor'
$BuildFile = Join-Path $RunDir 'build-inputs'

# 送るキーを人の打つキーと取り違えないよう、既定では使わない組み合わせを割り当てる。
# 同じ PC で普段使いのアプリが動いていても、F5 などの既定の割り当てを踏まない。
$Hotkeys = [ordered]@{
    screenshot           = 'Ctrl+Alt+Shift+F5'
    toggle_recording     = 'Ctrl+Alt+Shift+F6'
    save_replay          = 'Ctrl+Alt+Shift+F7'
    toggle_fullscreen    = 'Ctrl+Alt+Shift+F8'
    toggle_mute          = 'Ctrl+Alt+Shift+F9'
    volume_up            = 'Ctrl+Alt+Shift+F10'
    volume_down          = 'Ctrl+Alt+Shift+F11'
    reconnect_devices    = 'Ctrl+Alt+Shift+F12'
    toggle_always_on_top = 'Ctrl+Alt+Shift+F4'
}

Add-Type -AssemblyName System.Drawing
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;

public static class CvNative {
    [DllImport("user32.dll")] static extern void keybd_event(byte vk, byte scan, uint flags, UIntPtr extra);
    [DllImport("user32.dll")] static extern void mouse_event(uint flags, int dx, int dy, uint data, UIntPtr extra);
    [DllImport("user32.dll")] static extern bool SetCursorPos(int x, int y);
    [DllImport("user32.dll")] static extern bool SetForegroundWindow(IntPtr hwnd);
    [DllImport("user32.dll")] static extern bool GetClientRect(IntPtr hwnd, out RECT rect);
    [DllImport("user32.dll")] static extern bool ClientToScreen(IntPtr hwnd, ref POINT pt);
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hwnd, out RECT rect);
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr hwnd, IntPtr hdc, uint flags);
    [DllImport("kernel32.dll")] static extern void Sleep(uint ms);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr hwnd);
    [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc proc, IntPtr lparam);
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr hwnd, out uint pid);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetWindowText(IntPtr hwnd, System.Text.StringBuilder sb, int max);
    delegate bool EnumProc(IntPtr hwnd, IntPtr lparam);

    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }

    // winit はイベント用の見えないウィンドウも作るので、見えていて題名のあるものを選ぶ。
    public static IntPtr MainWindow(uint pid) {
        IntPtr found = IntPtr.Zero;
        EnumWindows((h, l) => {
            uint owner;
            GetWindowThreadProcessId(h, out owner);
            if (owner != pid || !IsWindowVisible(h)) return true;
            var sb = new System.Text.StringBuilder(256);
            GetWindowText(h, sb, 256);
            if (sb.Length == 0) return true;
            found = h;
            return false;
        }, IntPtr.Zero);
        return found;
    }

    public static void Keys(byte[] mods, byte key) {
        foreach (var m in mods) keybd_event(m, 0, 0, UIntPtr.Zero);
        keybd_event(key, 0, 0, UIntPtr.Zero);
        Sleep(40);
        keybd_event(key, 0, 2, UIntPtr.Zero);
        for (int i = mods.Length - 1; i >= 0; i--) keybd_event(mods[i], 0, 2, UIntPtr.Zero);
    }

    public static void Click(IntPtr hwnd, double fx, double fy, bool right, bool dbl) {
        RECT r; GetClientRect(hwnd, out r);
        var p = new POINT { X = (int)((r.Right - r.Left) * fx), Y = (int)((r.Bottom - r.Top) * fy) };
        ClientToScreen(hwnd, ref p);
        SetForegroundWindow(hwnd);
        SetCursorPos(p.X, p.Y);
        Sleep(80);
        uint down = right ? 0x0008u : 0x0002u, up = right ? 0x0010u : 0x0004u;
        int times = dbl ? 2 : 1;
        for (int i = 0; i < times; i++) {
            mouse_event(down, 0, 0, 0, UIntPtr.Zero);
            mouse_event(up, 0, 0, 0, UIntPtr.Zero);
            Sleep(60);
        }
    }

}
'@

function Get-AppProcess {
    if (-not (Test-Path -LiteralPath $PidFile)) { return $null }
    $id = [int](Get-Content -LiteralPath $PidFile -Raw)
    Get-Process -Id $id -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $Exe }
}

function Get-AppWindow {
    $p = Get-AppProcess
    if (-not $p) { throw "起動したプロセスが無い（$PidFile）。launch からやり直す" }
    $h = [CvNative]::MainWindow([uint32]$p.Id)
    if ($h -eq [IntPtr]::Zero) { throw "pid $($p.Id) のウィンドウが見つからない" }
    $h
}

function Get-LogFiles {
    $dir = Join-Path $ConfigDir 'logs'
    if (-not (Test-Path -LiteralPath $dir)) { return @() }
    @(Get-ChildItem -LiteralPath $dir -Filter *.log | Sort-Object Name)
}

# eframe / winit / wgpu の行を除き、アプリ本体（capturecard_viewer::...）の行だけを返す。
function Get-AppLogLines {
    foreach ($f in Get-LogFiles) {
        Get-Content -LiteralPath $f.FullName -Encoding utf8 | Where-Object { $_ -match '\] capturecard_viewer(::| )' }
    }
}

# wait が読み始める位置。操作（key / click / ui -Invoke）の直前に今の行数を書き、wait は
# そこより後の行だけを探して、一致した行の次へ進める。前の操作のログを今回の結果と取り違えない。
function Get-Cursor {
    if (Test-Path -LiteralPath $CursorFile) { [int](Get-Content -LiteralPath $CursorFile -Raw) } else { 0 }
}
# Cargo.toml / Cargo.lock の中身のハッシュ（"名前=SHA256" の行）。launch がビルドした時点の値を控え、doctor が比べる
function Get-ManifestHashes {
    foreach ($m in 'Cargo.toml', 'Cargo.lock') {
        "$m=$((Get-FileHash -LiteralPath (Join-Path $RepoRoot $m) -Algorithm SHA256).Hash)"
    }
}

function Set-Cursor([int]$line) { Set-Content -LiteralPath $CursorFile -Value $line -NoNewline }
function Set-CursorToEnd { Set-Cursor (@(Get-AppLogLines).Count) }

function Wait-Log([string]$regex, [int]$timeout, [int]$from) {
    $deadline = (Get-Date).AddSeconds($timeout)
    while ((Get-Date) -lt $deadline) {
        $lines = @(Get-AppLogLines)
        for ($i = $from; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match $regex) {
                Set-Cursor ($i + 1)
                return $lines[$i]
            }
        }
        if (-not (Get-AppProcess)) { throw "待っている間にプロセスが終わった（/$regex/）" }
        Start-Sleep -Milliseconds 250
    }
    throw "$timeout 秒待っても /$regex/ の行が（$from 行目より後に）出ない。log で確かめる"
}

function ConvertTo-KeyChord([string]$text) {
    if ($Hotkeys.Contains($text)) { $text = $Hotkeys[$text] }
    $mods = [System.Collections.Generic.List[byte]]::new()
    $key = $null
    foreach ($part in $text -split '\+') {
        switch -Regex ($part.Trim()) {
            '^(?i)ctrl$' { $mods.Add(0x11); continue }
            '^(?i)alt$' { $mods.Add(0x12); continue }
            '^(?i)shift$' { $mods.Add(0x10); continue }
            '^(?i)f([1-9]|1[0-9]|2[0-4])$' { $key = [byte](0x6F + [int]$Matches[1]); continue }
            '^[A-Za-z0-9]$' { $key = [byte][char]$part.Trim().ToUpper(); continue }
            default { throw "送れないキー: $part（Ctrl / Alt / Shift と F1〜F24・英数字だけ）" }
        }
    }
    if ($null -eq $key) { throw "通常キーが無い: $text" }
    [pscustomobject]@{ Mods = [byte[]]$mods.ToArray(); Key = $key }
}

function New-SeedConfig {
    # TOML の基本文字列にする（\ と " をエスケープ）。リテラル文字列だと ' を含むパスを書けない。
    $shots = (Join-Path $EvidenceDir 'shots').Replace('\', '\\').Replace('"', '\"')
    $recs = (Join-Path $EvidenceDir 'recordings').Replace('\', '\\').Replace('"', '\"')
    $hk = ($Hotkeys.GetEnumerator() | ForEach-Object { "$($_.Key) = `"$($_.Value)`"" }) -join "`n"
    @"
[video]
device_name = "Fake Camera 1"

[screenshot]
destination = "file"
save_folder = "$shots"
format = "png"

[recording]
folder = "$recs"
replay_enabled = true
replay_seconds = 10

[ui]
last_window_size = [960.0, 540.0]
last_window_pos = [80.0, 80.0]

[update]
check_on_startup = false

[hotkeys]
$hk
"@
}

switch ($Command) {
    'launch' {
        if (Get-AppProcess) { throw "この RunDir では既に起動している（pid $(Get-Content -LiteralPath $PidFile)）。stop してから使う" }
        New-Item -ItemType Directory -Force $ConfigDir, (Join-Path $EvidenceDir 'shots'), (Join-Path $EvidenceDir 'recordings') | Out-Null

        # 起動の前に release ビルドを通す。中身が変わっていなければ cargo はすぐ終わる。
        # 出力先は起動する $Exe と同じ target に固定する（CARGO_TARGET_DIR などで別の場所へ出させない）。
        # ビルドした時点の Cargo.toml / Cargo.lock の中身を控え、doctor が今の中身と比べる
        $buildLog = Join-Path $EvidenceDir 'build.log'
        & cargo build --locked --release --manifest-path (Join-Path $RepoRoot 'Cargo.toml') --target-dir (Join-Path $RepoRoot 'target') 2>&1 | Out-File -LiteralPath $buildLog
        if ($LASTEXITCODE -ne 0) { throw "cargo build --locked --release が失敗した（$buildLog）。別の RunDir で起動したままなら exe を書き換えられないので stop する" }
        Get-ManifestHashes | Set-Content -LiteralPath $BuildFile
        $configFile = Join-Path $ConfigDir 'default-config.toml'
        Remove-Item -LiteralPath $CursorFile -ErrorAction SilentlyContinue
        if ($ConfigToml) { Copy-Item -LiteralPath $ConfigToml -Destination $configFile -Force }
        elseif (-not (Test-Path -LiteralPath $configFile)) { New-SeedConfig | Set-Content -LiteralPath $configFile -Encoding utf8NoBOM }

        # ShellExecute で起動して、この補助のハンドルを 1 つも受け継がせない。CreateProcess で
        # 受け継がせると、`launch | Select-Object` のようにパイプへ流したとき、アプリが終わるまで
        # パイプが閉じず止まる（標準出力をファイルへ向けても、継承できるハンドルは渡ってしまう）。
        # 環境変数はこのプロセスに置き、子がそれを受け継ぐ。
        $env:CAPTURECARD_VIEWER_CONFIG_DIR = $ConfigDir
        $env:CAPTURECARD_VIEWER_LOG = $LogLevel
        $env:CAPTURECARD_VIEWER_FAKE_DEVICES = if ($Devices -gt 0) { "$Devices" } else { $null }
        $env:CAPTURECARD_VIEWER_FAKE_SCENARIO = if ($Scenario) { $Scenario } else { $null }
        $p = Start-Process -FilePath $Exe -WorkingDirectory ([WildcardPattern]::Escape($RunDir)) -PassThru
        Set-Content -LiteralPath $PidFile -Value $p.Id -NoNewline
        Write-Output "pid $($p.Id) を起動した。設定とログ: $ConfigDir / 証拠: $EvidenceDir"

        if ($Devices -gt 0) {
            $line = Wait-Log '最初のフレームが届いた' $TimeoutSec 0
            Write-Output "準備完了: $line"
        }
        else {
            Wait-Log 'を起動した' $TimeoutSec 0 | Out-Null
            Write-Output '起動した（実機で開くので、最初のフレームは待たない）'
        }
    }
    'doctor' {
        $ok = $true
        $p = Get-AppProcess
        if ($p) { Write-Output "OK  プロセス: pid $($p.Id)（$($p.Path)）" }
        else { Write-Output "NG  プロセス: $PidFile のプロセスが動いていない、または $Exe ではない"; $ok = $false }

        $built = (Get-Item -LiteralPath $Exe -ErrorAction SilentlyContinue).LastWriteTime
        # ソースは更新日時で比べる。Cargo.toml / Cargo.lock は git の操作やツールが中身を変えずに
        # 更新日時だけを新しくするので、launch がビルドした時点の中身と比べる
        $newest = @(Get-ChildItem -LiteralPath (Join-Path $RepoRoot 'src') -Recurse -File) +
            @(Get-Item -LiteralPath (Join-Path $RepoRoot 'build.rs'), (Join-Path $RepoRoot 'app.rc')) |
            Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if ($built -and $built -ge $newest.LastWriteTime) { Write-Output "OK  exe はソースより新しい（$built）" }
        else { Write-Output "NG  exe がソースより古い（exe $built / $($newest.Name) $($newest.LastWriteTime)）。stop して launch し直す"; $ok = $false }
        $atBuild = if (Test-Path -LiteralPath $BuildFile) { @(Get-Content -LiteralPath $BuildFile) } else { @() }
        $changed = @(Get-ManifestHashes | Where-Object { $atBuild -notcontains $_ } | ForEach-Object { ($_ -split '=')[0] })
        if (-not $atBuild) { Write-Output "NG  $BuildFile が無い（launch から起動していない）"; $ok = $false }
        elseif ($changed) { Write-Output "NG  ビルドのあとで中身が変わった: $($changed -join ', ')。stop して launch し直す"; $ok = $false }
        else { Write-Output 'OK  Cargo.toml / Cargo.lock の中身はビルドしたときと同じ' }

        $lines = @(Get-AppLogLines)
        $start = $lines | Where-Object { $_ -match 'を起動した' } | Select-Object -Last 1
        if ($start) { Write-Output "OK  ログ: $start" } else { Write-Output "NG  $ConfigDir\logs にアプリのログが無い"; $ok = $false }
        $cfgLine = $lines | Where-Object { $_ -match '設定ファイル: ' } | Select-Object -Last 1
        if ($cfgLine -and $cfgLine.Contains($ConfigDir)) { Write-Output "OK  設定: $ConfigDir の設定ファイルを使っている" }
        else { Write-Output "NG  設定ファイルが $ConfigDir ではない（%AppData% の設定に触っている恐れ）: $cfgLine"; $ok = $false }
        $frame = $lines | Where-Object { $_ -match '最初のフレームが届いた' } | Select-Object -Last 1
        if ($frame) { Write-Output "OK  映像: $frame" } else { Write-Output "--  映像: 最初のフレームの行がまだ無い" }
        $errs = @($lines | Where-Object { $_ -match '\[(ERROR|WARN )\]' })
        Write-Output "--  WARN / ERROR: $($errs.Count) 行"
        $errs | Select-Object -Last 5 | ForEach-Object { Write-Output "    $_" }
        if (-not $ok) { exit 1 }
    }
    'key' {
        if (-not $Chord) { throw '-Chord が要る（例: screenshot、toggle_recording、Ctrl+Alt+Shift+F5）' }
        if (-not (Get-AppProcess)) { throw '起動したプロセスが無い' }
        $c = ConvertTo-KeyChord $Chord
        Set-CursorToEnd
        [CvNative]::Keys($c.Mods, $c.Key)
        Write-Output "送った: $Chord"
    }
    'click' {
        Set-CursorToEnd
        [CvNative]::Click((Get-AppWindow), $X, $Y, [bool]$Right, [bool]$Double)
        Write-Output "クリックした（$X, $Y、右: $([bool]$Right)、ダブル: $([bool]$Double)）"
    }
    'ui' {
        Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
        $root = [System.Windows.Automation.AutomationElement]::FromHandle((Get-AppWindow))
        $all = $root.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
        $items = foreach ($e in $all) {
            $c = $e.Current
            if ($c.Name) { [pscustomobject]@{ Name = $c.Name; Type = $c.ControlType.ProgrammaticName -replace '^ControlType\.', ''; Element = $e } }
        }
        if (-not $Name) { $items | Select-Object Type, Name | Format-Table -AutoSize | Out-String -Width 200; break }
        # 完全一致を優先し、無ければ前方一致（「録画を停止（00:00:07）」のように経過時間が付く項目がある）。
        $hit = @($items | Where-Object { $_.Name -eq $Name })
        if ($hit.Count -eq 0) { $hit = @($items | Where-Object { $_.Name.StartsWith($Name) }) }
        if ($hit.Count -eq 0) { throw "名前が '$Name' の要素が無い。-Name なしで一覧を見る" }
        if (-not $Invoke) { $hit | Select-Object Type, Name | Format-Table -AutoSize | Out-String; break }
        Set-CursorToEnd
        $e = $hit[0].Element
        $uiPattern = $null
        if ($e.TryGetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern, [ref]$uiPattern)) { $uiPattern.Invoke() }
        elseif ($e.TryGetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern, [ref]$uiPattern)) { $uiPattern.Toggle() }
        elseif ($e.TryGetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern, [ref]$uiPattern)) { $uiPattern.Select() }
        else { throw "'$Name' は Invoke / Toggle / Select のどれも受け付けない" }
        Write-Output "操作した: $($hit[0].Type) '$Name'"
    }
    'capture' {
        if (-not $Name) { throw '-Name が要る（ファイル名になる）' }
        $path = Join-Path $EvidenceDir "window-$Name.png"
        $h = Get-AppWindow
        $r = [CvNative+RECT]::new()
        [void][CvNative]::GetWindowRect($h, [ref]$r)
        $bmp = [System.Drawing.Bitmap]::new($r.Right - $r.Left, $r.Bottom - $r.Top)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $hdc = $g.GetHdc()
        # PW_RENDERFULLCONTENT（2）で、他のウィンドウに隠れていても DX / GL の中身ごと撮る。
        [void][CvNative]::PrintWindow($h, $hdc, 2)
        $g.ReleaseHdc($hdc); $g.Dispose()
        $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
        Write-Output "撮った: $path"
    }
    'log' {
        $lines = Get-AppLogLines
        if ($Pattern) { $lines = $lines | Where-Object { $_ -match $Pattern } }
        $lines | Select-Object -Last $Tail
    }
    'wait' {
        if (-not $Pattern) { throw '-Pattern が要る' }
        Wait-Log $Pattern $TimeoutSec $(if ($FromStart) { 0 } else { Get-Cursor })
    }
    'stop' {
        # 出力は後片付けが終わってから出す。`stop | Select-Object -First 1` のように読み手が先に
        # 閉じると、PowerShell はこのプロセスを止めるので、途中で出すと写しと削除が走らない。
        $p = Get-AppProcess
        if ($p) {
            # 閉じる要求で on_exit を通す（録画の Finalize と設定の保存が走る）。
            [void]$p.CloseMainWindow()
            if (-not $p.WaitForExit(15000)) {
                $result = "15 秒で終わらないので pid $($p.Id) を止めた（録画の Finalize と設定の保存は走っていない）"
                Stop-Process -Id $p.Id -Force
                if (-not $p.WaitForExit(10000)) { throw "pid $($p.Id) を強制終了しても終わらない。config は消さずに残す" }
            }
            else { $result = "pid $($p.Id) が閉じる要求で終わった" }
        }
        else { $result = '止めるプロセスは無い（起動していないか、既に終わっている）' }

        if (Test-Path -LiteralPath $ConfigDir) {
            New-Item -ItemType Directory -Force $EvidenceDir | Out-Null
            Get-LogFiles | Copy-Item -Destination $EvidenceDir
            $cfg = Join-Path $ConfigDir 'default-config.toml'
            if (Test-Path -LiteralPath $cfg) { Copy-Item -LiteralPath $cfg -Destination (Join-Path $EvidenceDir 'default-config.after.toml') }
            Remove-Item -LiteralPath $ConfigDir -Recurse -Force
        }
        Remove-Item -LiteralPath $PidFile -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $CursorFile -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $BuildFile -ErrorAction SilentlyContinue
        Write-Output $result
        Write-Output "証拠は残してある: $EvidenceDir"
        Get-ChildItem -LiteralPath $EvidenceDir -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object { "  $($_.FullName)（$($_.Length) バイト）" }
    }
}
