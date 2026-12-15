---
name: verify-app
description: Capturecard_Viewer（Windows のデスクトップアプリ）を release ビルドとフェイクデバイスで起動し、利用者と同じ操作（ホットキー、右クリックメニュー、設定ダイアログ）で動かして、ログ・保存されたファイル・ウィンドウの画像で動作を確かめる手順。映像・音声・録画・スクリーンショット・ホットキー・メニュー・設定ダイアログに触れる変更を「動くことを確かめて」「実機（フェイク）で見て」「デグレしていないか確認して」と言われたとき、マージ前の確認で使う。fmt / clippy / build / test は verify skill の側。
---

# アプリを動かして確かめる

`cargo test` が通っても、アプリとして動くとは限らない。この skill は**利用者と同じ入口**（グローバルなホットキー、右クリックメニュー、設定ダイアログ）からアプリを動かし、**結果として残るもの**（ログの行、保存された PNG / MP4、設定ファイル、ウィンドウの画像）で確かめる。

- コードの検証（fmt → clippy → release ビルド → test）は `.claude/skills/verify/SKILL.md`。この skill はその後に使う
- 機能ごとの手順は [`features/README.md`](features/README.md) の機能マップ。**確かめる前に該当する機能の節を読む**
- キャプチャーボードの実機でしか見えないもの（実機の映像・音声の質、DirectShow の COM の組み立て）は確かめられない。`docs/MANUAL-TEST.md` の項目を名指しして人に頼む

補助は `scripts/cv.ps1`（PowerShell 7）1 本で、サブコマンドで使い分ける。以下 `$cv` はそのパス、`$rd` は今回の作業フォルダ（**絶対パス**）を指す。

```powershell
$cv = "<リポジトリ>\.claude\skills\verify-app\scripts\cv.ps1"
$rd = "<スクラッチパッド>\cv-<名前>"   # 例: 作業のたびに新しいフォルダ
```

## 起動（launch）

`launch` は起動の前に `cargo build --locked --release` を通し（出力先はリポジトリの `target` に固定し、`CARGO_TARGET_DIR` には従わない）、`target\release\capturecard_viewer.exe` を起動する（dev ビルドは使わない）。中身が変わっていなければ cargo はすぐ終わる。ビルドの出力は `$rd\evidence\build.log`。別の RunDir で起動したままだと exe を書き換えられずビルドが失敗するので、先にそちらを `stop` する。

```powershell
pwsh -NoProfile -File $cv launch -RunDir $rd
```

- `$rd\config\` に設定ファイルを作り、`CAPTURECARD_VIEWER_CONFIG_DIR` で指す。**`%AppData%` の利用者の設定には触らない**。ログも `$rd\config\logs\` に出る
- `CAPTURECARD_VIEWER_FAKE_DEVICES=1` で、実機の代わりにフェイク（「Fake Camera 1」= カラーバー、正弦波の音声入力）で動く
- 用意する設定（`$rd\config\default-config.toml` が無いときだけ書く）:
  - スクリーンショットはファイルへ、保存先は `$rd\evidence\shots\`
  - 録画の保存先は `$rd\evidence\recordings\`、リプレイバッファ ON（10 秒）
  - 起動時の更新の確認は OFF（ネットワークとダイアログを避ける）
  - ホットキーは `Ctrl+Alt+Shift+F4`〜`F12`（下の表）。普段使いのアプリが同じ PC で動いていても、既定の `F5` などを踏まない
- **準備完了**は、ログに `最初のフレームが届いた` が出たとき（フェイクでは起動から 1 秒前後）。出るまで最大 `-TimeoutSec`（既定 20 秒）待つ。時間切れで `launch` が失敗しても**アプリは動いたまま**なので、`log` で理由を見てから必ず `stop` する（映像が出ない状態をわざと作るときは、この失敗を無視して続ける）
- 主な引数:
  - `-Devices <台数>`: フェイクの台数。`0` で実機。実機では最初のフレームを待たない
  - `-Scenario <..>`: `CAPTURECARD_VIEWER_FAKE_SCENARIO`。`disconnect:10`、`fail:3`、`audio-pin` など（`docs/BUILD.md` の「開発者向けの環境変数」）
  - `-LogLevel debug`: ログを詳しくする
  - `-ConfigToml <ファイル>`: 用意した設定の代わりに、このファイルを写して使う
- 同じ `$rd` で 2 つは起動できない（`launch` が断る）。**フォルダを分ければ並べて起動できる**。ただしホットキーは PC 全体で受けるので、送ったキーは起動している全部のインスタンスに届く。並べるときはホットキーを使う手順を同時に走らせない

| ホットキー名（`key -Chord` に渡す） | キー |
|---|---|
| `screenshot` | Ctrl+Alt+Shift+F5 |
| `toggle_recording` | Ctrl+Alt+Shift+F6 |
| `save_replay` | Ctrl+Alt+Shift+F7 |
| `toggle_fullscreen` | Ctrl+Alt+Shift+F8 |
| `toggle_mute` | Ctrl+Alt+Shift+F9 |
| `volume_up` / `volume_down` | Ctrl+Alt+Shift+F10 / F11 |
| `reconnect_devices` | Ctrl+Alt+Shift+F12 |
| `toggle_always_on_top` | Ctrl+Alt+Shift+F4 |

## 状態の確認（doctor）

何かおかしいと思ったら、まずこれを走らせる。読むだけで何も変えない。

```powershell
pwsh -NoProfile -File $cv doctor -RunDir $rd
```

確かめるのは、プロセスが `$rd\pid` のもので `target\release` の exe であること、**exe が今のソースのものであること**（`src` と `build.rs` / `app.rc` は exe との更新日時で、`Cargo.toml` / `Cargo.lock` は `launch` がビルドした時点の中身のハッシュ（`$rd\build-inputs`）で比べる。NG なら `stop` して `launch` し直す）、設定ファイルが `$rd\config` のものであること、最初のフレームが届いたか、WARN / ERROR の行。NG があれば終了コード 1。

フェイクで動かすと WARN が 2 行は必ず出る（`CAPTURECARD_VIEWER_CONFIG_DIR が指定されているので…` と `CAPTURECARD_VIEWER_FAKE_DEVICES が指定されているので…`）。これは異常ではない。

## 操作（drive）

| サブコマンド | すること |
|---|---|
| `key -Chord <名前 \| 文字列>` | ホットキーを送る（`SendInput` 相当。低レベルのキーボードフックが受ける）。名前は上の表、文字列なら `Ctrl+Alt+Shift+F5` の形 |
| `click [-Right] [-Double] [-X 0.5] [-Y 0.5]` | ウィンドウのクライアント領域の割合の位置をクリックする。**マウスカーソルが動く**。`-Right` で右クリックメニューを開く |
| `ui` | ウィンドウの UI Automation（egui の AccessKit）の要素を `種類 / 名前` で一覧する |
| `ui -Name <名前> -Invoke` | 名前の一致する要素を押す（ボタンは Invoke、チェックボックスは Toggle、選択肢は Select）。完全一致が無ければ前方一致（「録画を停止（00:00:07）」は `-Name 録画を停止` で押せる） |
| `wait -Pattern <正規表現> [-TimeoutSec 20] [-FromStart]` | アプリのログにその行が出るまで待つ。読み始める位置は下の「ログの読み位置」 |

**右クリックメニューと設定ダイアログは座標ではなく名前で押す。** 開いてから `ui` で一覧し、出てきた名前をそのまま `-Name` に渡す。

```powershell
pwsh -NoProfile -File $cv click -RunDir $rd -Right          # メニューを開く
pwsh -NoProfile -File $cv ui -RunDir $rd                    # 「ミュート」「録画を開始」「詳細設定...」などが並ぶ
pwsh -NoProfile -File $cv ui -RunDir $rd -Name '詳細設定...' -Invoke
pwsh -NoProfile -File $cv ui -RunDir $rd -Name 'キャンセル' -Invoke
```

### ログの読み位置

同じ起動の中で操作を重ねると、前の操作のログ行が残っている。`wait` がそれを拾うと、今回の操作が失敗していても成功に見える。これを防ぐため、`cv.ps1` は `$rd\cursor` に「どこから読むか」を持つ。

- `key` / `click` / `ui -Invoke` は、操作の直前にその時点のログの末尾を読み位置にする。続く `wait` は、その操作より後に出た行だけを探す
- `wait` は一致した行の次へ読み位置を進める。`wait` を続けて並べると、その順にログへ出たことを確かめられる（例: 再接続の要求 → 接続 → 最初のフレーム）
- `launch` は読み位置を先頭に戻す。`stop` がログごと `config\` を消すので、同じ `$rd` で起動し直しても前の起動のログは残らない
- 先頭から探したいときだけ `-FromStart` を付ける。`log` は読み位置に関係なく末尾を出す

UI の文字列は言語の設定で変わる。用意する設定は言語を書かないので、日本語の Windows なら日本語の名前になる。

## 証拠（evidence）

証拠はすべて `$rd\evidence\` に集まり、**`stop` でも消さない**。

| 何を | どこに | どう取る |
|---|---|---|
| ウィンドウの画像 | `evidence\window-<名前>.png` | `capture -RunDir $rd -Name <名前>`（他のウィンドウに隠れていても中身ごと撮る） |
| スクリーンショット | `evidence\shots\*.png` | アプリが保存したもの |
| 録画・リプレイ | `evidence\recordings\*.mp4` | アプリが保存したもの。中身は `ffprobe -v error -show_entries stream=codec_type,codec_name,width,height,duration -of compact <mp4>` |
| ログ | `evidence\capturecard_viewer-*.log` | `stop` が写す。動いている間は `log -RunDir $rd [-Pattern <正規表現>]`（アプリ本体の行だけ） |
| 終了時の設定ファイル | `evidence\default-config.after.toml` | `stop` が写す。設定の書き戻しを確かめる。**`stop` が強制終了したと表示したときは、終了時の保存が走っていないので、書き戻しの証拠に使わない** |

証拠として認めるもの:

- **利用者の入口から動かす。** ホットキー、右クリックメニュー、設定ダイアログ。設定ファイルを書き換えて起動し直すのは、その機能の入口が設定ファイルそのもののときだけ（例: 壊れた設定ファイルからの復帰）
- **操作と結果の両方を残す。** 操作の直前と直後の `capture`、操作に対応するログの行
- **副作用を確かめる。** 「保存した」のログだけで済ませず、ファイルがあること・大きさが 0 でないこと・`ffprobe` で映像と音声のストリームがあることまで見る。トーストが出たかどうかではなく、トーストが知らせている結果を見る
- フェイクで確かめたことは「フェイクで確かめた」と書く。実機で確かめたことにしない

## 後片付け（stop）

```powershell
pwsh -NoProfile -File $cv stop -RunDir $rd
```

- `$rd\pid` のプロセス**だけ**に閉じる要求を送る（終了処理で録画の `Finalize` と設定の保存が走る）。15 秒で終わらなければその pid だけを強制終了し、そう表示する。**プロセス名で止めない**（利用者が普段使いのアプリを動かしていることがある）
- ログと終了時の設定ファイルを `evidence\` へ写してから `$rd\config\` を消す
- 途中で失敗したときも必ず走らせる。起動したままの exe はグローバルなホットキーを握り続ける
- `evidence\` は消さない。報告にそのパスを書く

## 機能マップ

[`features/README.md`](features/README.md)。機能ごとに、利用者からの入口・操作の手順・確かめる結果・落とし穴を置いてある。変更が触った機能の入口を**全部**通す。都合のよい 1 つの入口だけを通して「確かめた」と言わない。
