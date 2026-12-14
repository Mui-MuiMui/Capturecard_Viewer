# 変更履歴

このファイルの書式は [Keep a Changelog](https://keepachangelog.com/ja/1.1.0/) に従い、バージョン番号は [セマンティック バージョニング](https://semver.org/lang/ja/) に従う。

## [未リリース]

## [1.7.2] - 2026-12-14

1.7.1 以降の修正をまとめたバージョン。設定ファイルは 1.7.1 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **依存ライブラリの脆弱性を解消した**: 機能と見た目は 1.7.1 から変わらない

<hr>

Fixes since 1.7.1. Config files from 1.7.1 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Fixed vulnerabilities in a dependency**: features and appearance are unchanged from 1.7.1

### セキュリティ

- 依存ライブラリの serde_json を 1.0.157 へ上げ、RustSec の勧告 RUSTSEC-2026-0649 / 0650 / 0659（信頼できない JSON の読み取りでスタックオーバーフローするなど）を解消した（#591）

## [1.7.1] - 2026-11-23

1.7.0 以降の修正をまとめたバージョン。設定ファイルは 1.7.0 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **依存ライブラリの脆弱性を解消した**: 機能と見た目は 1.7.0 から変わらない

<hr>

Fixes since 1.7.0. Config files from 1.7.0 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Fixed a vulnerability in a dependency**: features and appearance are unchanged from 1.7.0

### セキュリティ

- 依存ライブラリの url を 2.5.9 へ上げ、RustSec の勧告 RUSTSEC-2026-0592（入れ子の `blob:` URL でスタックオーバーフローする）を解消した（#586）

## [1.7.0] - 2026-11-20

1.6.3 以降の変更をまとめたバージョン。設定ファイルは 1.6.3 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **起動中はモニターをオフにさせないようにした**: 映像を流しっぱなしで見ている間に画面が消えない。設定画面の「その他」タブの「画面の電源」で切り替えられ、既定はオン
- **最小化している間に押した音量・ミュート・デバイス再接続のホットキーが、その場で効くようにした**: これまでは元に戻したときにまとめて実行されていた

<hr>

Changes since 1.6.3. Config files from 1.6.3 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **The monitor no longer turns off while the app is running**: the screen stays on while you watch the video. Toggle it with "Display power" on the "Other" tab of the settings. It is on by default
- **Volume, mute and reconnect hotkeys now take effect immediately while the window is minimized**: previously they were all run at once when the window was restored

### 追加

- 起動中はモニターをオフにさせないようにした。映像を流しっぱなしで見ている間に画面が消えなくなる。その間は PC の自動のスリープも止まる。最小化している間も効く。設定画面の「その他」タブの「画面の電源」で切り替えられ、既定はオン（#574）

### 修正

- 最小化している間に押した音量・ミュート・デバイス再接続のホットキーが、その場で効かず、元に戻したときにまとめて実行されていた。最小化したことをホットキーの側へ伝えられていなかったため。最小化中もその場で効くようにした（#579）

## [1.6.3] - 2026-11-07

1.6.2 以降の変更をまとめたバージョン。設定ファイルは 1.6.2 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **映像と音声を別々のデバイスとして出すキャプチャーボード（Elgato Game Capture HD60 Pro など）で、オーディオ入力の「[映像デバイスと連動]」を選べるようにした**（HD60 Pro の実機では確かめていない）
- **README に既知の不具合と対処方法を書いた**: G-SYNC のモニターで、フルスクリーン時にアプリのフォーカスを外すとカクつく

<hr>

Changes since 1.6.2. Config files from 1.6.2 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **"[Linked to video device]" can now be chosen as the audio input for capture cards that expose video and audio as separate devices (such as the Elgato Game Capture HD60 Pro)** (not yet tested on an actual HD60 Pro)
- **The README now lists a known issue and its workaround**: on a G-SYNC monitor, the video stutters for a moment when the app loses focus in fullscreen

### 追加

- 映像デバイスが音声を別の DirectShow のフィルターとして出すキャプチャーボード（Elgato Game Capture HD60 Pro の「(Video)」と「(Audio)」など）でも、オーディオ入力の「[映像デバイスと連動]」を選べるようにした。映像デバイスと名前の対になる音声のフィルターを映像と一緒に開き、そこから音を取る。Windows の録音デバイス（マイク）経由より音質がよい見込み（実機では確かめていない）。設定ファイルが無い初回の起動では、対があれば自動でこれが選ばれる。Windows の録音デバイスとしてしか音を出さないボード（Live Gamer EXTREME 3 など）では今までどおり選べず、ポインターを重ねると録音デバイスを選ぶよう案内が出る（#562）
- README の「既知の不具合」に、フルスクリーン時にアプリのフォーカスを外すとカクつく件と対処方法（NVIDIA コントロールパネルでこのアプリだけ「固定リフレッシュ」にする）を書いた（#557）

### 修正

- 設定ファイルが無い初回の起動で、映像デバイスに音声が付いていない（映像デバイスの音声を選べない）とき、オーディオ入力の既定が録音デバイスの一覧の先頭（マイクのことが多い）になっていた。開いた映像デバイスと名前の型番が同じ録音デバイス（「デジタル オーディオ インターフェイス (Game Capture HD60 Pro)」など）があれば、そちらを選ぶようにした。Elgato Game Capture HD60 Pro のように、音声を別の録音デバイスで出すキャプチャーボード向け（#562）

## [1.6.2] - 2026-11-07

1.6.1 以降の修正をまとめたバージョン。設定ファイルは 1.6.1 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **フルスクリーンの不具合を 2 つ直した**: 他のアプリへフォーカスを移している間に映像の FPS が落ちて見える、タイトルバーを隠したときに画面の上端に白い線が出る
- **Bluetooth のヘッドホンが外れたあとも音が戻るようにした**: 出力が「既定のデバイス」のとき、再接続が失敗し続けてアプリを再起動するまで音が出なかった。スクリーンショットの効果音も同じ

<hr>

Fixes since 1.6.1. Config files from 1.6.1 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Two fullscreen fixes**: video no longer appears to drop frames while another app has focus, and a white line no longer shows at the top of the screen when the title bar is hidden
- **Audio comes back after Bluetooth headphones disconnect**: with the output set to "Default device", reconnecting kept failing until the app was restarted. The screenshot sound is fixed the same way

### 修正

- タイトルバーを表示したままフルスクリーンにして他のアプリへフォーカスを移すと、映像の FPS が落ちて見えることがあったのを直した。画面へ出す前に溜めるフレーム数を 1 から 2 にした。画面に出るのはそのときの最新の 1 枚のままなので、遅れは増えない（#501）
- タイトルバーを隠したままフルスクリーンにすると、画面の上端に 1px の線が残り、他のウィンドウへフォーカスを移すと白い線に見えていたのを直した。映像は画面の上端から下端までちょうどに出る
- 音声の出力が「既定のデバイス」のとき、Bluetooth のヘッドホンなどの既定の出力が外れると、再接続が「出力デバイスの既定の設定を取得できない: Failed to get audio client: スレッド モードを設定してから変更することはできません。」で失敗し続け、アプリを再起動するまで音が戻らなかった。使っている音声ライブラリ（cpal 0.18.2）の不具合（RustAudio/cpal#1402）を避けるため、「既定のデバイス」はそのときの既定の物理デバイスとして開くようにした。Windows 側で既定の出力を切り替えたときは、今までどおり 4 秒ほどで新しい既定へ開き直す（#552）
- 同じく Bluetooth のヘッドホンなどの既定の出力が外れたあと、スクリーンショットの効果音が鳴らない、または既定でない別の出力から鳴ることがあったのを直した。効果音もそのときの既定の物理デバイスで鳴らす（#554）

## [1.6.1] - 2026-10-25

1.6.0 以降の修正をまとめたバージョン。設定ファイルは 1.6.0 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **不具合の修正が中心**: 設定ファイルを読めなかったことを知らせない、繋がらないデバイスがあるとログが大きくなり続ける、映像デバイスの音声で左右が入れ替わりうる、などを直した
- **更新の置き換えを失敗しにくくした**: ウイルス対策ソフトがファイルを調べている間の一時的な失敗で止まりにくくし、前のバージョンを 1 分ほど残すようにした
- **UI の部品を新しくした**: ボタンの余白と角の丸みが少し大きくなった。表示の遅れは変わらない（同じ日の撮り比べで差なし）

<hr>

Mostly fixes since 1.6.0. Config files from 1.6.0 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Mainly bug fixes**: the app now tells you when it could not read the settings file, the log no longer keeps growing while a device stays disconnected, and the left and right channels can no longer swap when using the video device's audio, among others
- **Updating fails less often**: brief failures while antivirus software scans the file no longer stop the update, and the previous version is kept for about a minute
- **Newer UI toolkit**: buttons have slightly larger padding and rounder corners. Display latency is unchanged (no difference when filmed side by side on the same day)

### 追加

- ログに 5 分ごとの「表示の観測値」（取り込んだ速さ、取り込む前に上書きされた枚数、到着からテクスチャ更新までの遅れ、描画の CPU 時間）と、フルスクリーンの出入りを残すようにした。長時間動かしたあとに映像がカクつく・遅れて見えるときの切り分けに使う。`docs/TROUBLESHOOTING.md` に回避策（フルスクリーンの入り直し）と報告してほしい内容を足した（#501）
- 統計 OSD の FPS の行の後ろに「表示」の速さ（直近 1 秒に画面へ取り込んだ枚/秒）を出すようにした。キャプチャーボードから届く速さと並べて、画面の側だけが落ちているかをその場で見分けられる（#526）
- 遅延の撮り比べのための試験用の環境変数 `CAPTURECARD_VIEWER_PRESENT_MODE`（`mailbox` / `fifo`）と `CAPTURECARD_VIEWER_FRAME_LATENCY`（`1` / `2`）を足した。指定しなければ今までどおり。統計 OSD の「描画」の行に溜めるフレーム数も出すようにした（例: `wgpu Dx12 Mailbox latency 1 / <GPU の名前>`）。使い方は `docs/LATENCY.md` の「present の計測」（#476）

### 変更

- UI の部品（egui）を 0.37 に上げた。設定ダイアログと右クリックメニューのボタンの余白と角の丸みが少し大きくなり、1 行が 2px 高くなった。元の見た目へ戻す設定は無い。設定ダイアログのコンボボックス・スライダー・入力欄に、読み上げソフトが読む名前（横の見出し）を付けた（#514）

### 修正

- ホットキーの受け付け（キーボードフック）が途中で止まると、アプリを再起動するまでホットキーが効かなかった。10 秒ほどで自動で作り直して元に戻すようにした。3 回続けて戻せなければ作り直しをやめ、「接続状態」タブに理由を残す（#508）
- 起動時に設定ファイルを読めず既定値で起動したとき（読めなかったファイルは `.bak` へ退避する）、退避もできずに設定の自動保存を止めたときに、トーストと設定ダイアログの「接続状態」タブで知らせるようにした。退避先のファイル名も出す。あわせて設定ファイルの効果音の音量（`[screenshot] sound_volume`）に数値でない値や 0〜200% の外の値が書かれていたら、既定値か範囲の端として読むようにした（#505）
- キャプチャーボードやオーディオデバイスが繋がらないまま長く起動していると、再試行のたびにログが書かれてログファイルが際限なく大きくなっていた。同じ理由の失敗が続く間は、最初の 3 回・5 回目・100 回目までは 10 回ごと・以後 100 回ごとだけ残し、理由が変わったときと繋がったとき（何回目か、かかった時間）は必ず残すようにした。すべての回は `CAPTURECARD_VIEWER_LOG=debug` で読める（#506）
- 音声の入力が「映像デバイスの音声」（DirectShow の音声ピン）のとき、デバイスが音声をチャンネルの途中で区切って渡すと、手元で聞く音（区切りがサンプルの途中なら録画も）の左右がそれ以降入れ替わりうる作りになっていた。該当する機種は見つかっていない（AVerMedia GC551 は区切りが揃っている）が、起きうる形を直した。区切りの端数を次の区切りへ持ち越して組み直すので、録画とパススルーのどちらでも、区切りの位置によらず左右がずれない。あわせて、流れの途中で音声ピンの形式が変わって音を捨てているときは、その理由をログに残すようにした（#511）
- スクリーンショットの効果音に選んだファイルがあるのに読めない（アクセス権が無い、ネットワークドライブが切れているなど）とき、2 秒ごとに読み直してログを書き続けていた。読み直すのは効果音の設定を変えたとき、設定ダイアログの「適用」「OK」を押したとき（直してすぐ鳴らしたいときはこれ）と、30 秒から倍にしていき最長 5 分の間隔での自動の読み直しだけにした。同じ理由で読めない間のトーストは 1 度だけ出す。あわせて、効果音の読み込みが終わらないうちに閉じても待たずに終了するようにした（#507）
- 設定ファイルを手で書き換えて `Control+A` と `Ctrl+A`（`Win` / `Windows` / `Super` も同じ）のように別名で同じキーを 2 つのアクションに割り当てたとき、「ホットキー」タブの重複の注意書きと入力ダイアログの重複の判定に掛からなかった。登録と同じ解釈で比べるようにした（#531）
- 設定ファイルを手で書き換えて、色空間・保存形式・JPEG 品質・音量などの項目に型の違う値（`color_space = 5`、`jpeg_quality = 90.0` など）を書くと、ファイル全体が読めないものとして退避され、全設定が既定値に戻っていた。その項目だけを既定値にしてログに残すようにした。真偽値・名前・パス・解像度などの項目は今までどおり退避して知らせる（#531）
- 設定ダイアログのスクロール位置がタブの間で共有され、長いタブを下へ送ってから別のタブへ移ると、先頭が隠れたまま開いていた。タブごとに覚えるようにした（#531）
- 設定ダイアログの「スクリーンショット設定」タブを開いただけで、保存先のパスが書き換わることがあった（Windows のパスとして正しくても、文字列にできない文字を含むと「�」に置き換わっていた）。欄を編集したときだけ書き戻すようにした（#531）
- 容量の表記を計算に合わせて MiB に揃えた（更新のダイアログのダウンロード量、録画の空き容量のトースト。以前は MB と出ていた）（#531）
- 「更新する」で exe を置き換えるとき、ウイルス対策ソフトがファイルを調べている間などの一時的な失敗で「exe を置き換えられない」になりやすかった。改名 1 回につき 1 秒近くまで試し直すようにした。あわせて、更新する前のバージョン（exe の隣の `.old`）を新しいバージョンの起動直後には消さず、1 分ほど動いてから消すようにした（それより前に閉じると残り、次に起動して 1 分ほど動いたときに消える）。新しいバージョンが起動してすぐ落ちたときに手で戻せる。戻し方は `docs/TROUBLESHOOTING.md` の「更新のあとアプリが起動しない」（#540）
- 録画とリプレイバッファで、最初のフレームを変換し終える前にエンコーダを作っていた。ハードウェアエンコーダは作るのに時間がかかることがあり、その間に届いたフレームが録画に入らずに落ちることがあった。エンコーダを作るのを、最初のフレームを変換して手放したあとにした（#504）
- 同じ型番の GPU を 2 枚挿した PC で、起動前の確認と実際の描画とで別の GPU を選びうる作りになっていた。GPU を一意の識別子（LUID）で突き合わせるようにした（#512）

## [1.6.0] - 2026-10-11

1.5.0 以降の変更をまとめたバージョン。設定ファイルは 1.5.0 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **映像の遅延をさらに減らした（約 28ms → 約 22ms）**: 「映像の開き方」が「自動」のとき、Media Foundation と DirectShow の両方で開けるキャプチャーボードは DirectShow で開くようにした（約 6ms 短い）。画面の描画を OpenGL から DirectX 12（フリップモデル）に変え、フルスクリーンでは Windows の合成を通らずに画面へ出すようにした（描いてから画面に出るまでが平均 約 3ms 短く、ばらつきも小さい）。実機（1080p60、Live Gamer EXTREME 3）でパススルーに対する遅れは約 28ms から約 22ms に（`docs/LATENCY.md`）
- **今までどおりに戻す手段**: 「映像の開き方」を「Media Foundation」にすれば以前の経路で開く。環境変数 `CAPTURECARD_VIEWER_RENDERER=glow` で OpenGL の描画に戻せる。DirectX 12 に対応した GPU が無い環境では自動で OpenGL で描く
- **MJPEG / RGB24 でも色レンジと映像調整が効く**ようになった。黒が潰れて見える場合は色レンジを「フル」にする
- exe が約 10.6MB から約 14.3MB になった（DirectX 12 の描画の部品の分）

<hr>

All changes since 1.5.0. Config files from 1.5.0 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Even lower video latency (about 28 ms → about 22 ms)**: with "Open video with" set to "Auto", capture cards that both Media Foundation and DirectShow can open are now opened through DirectShow (about 6 ms shorter). Rendering moved from OpenGL to DirectX 12 (flip model), so in fullscreen the picture reaches the screen without going through Windows' compositor (about 3 ms less on average from draw to display, with less jitter). On real hardware (1080p60, Live Gamer EXTREME 3) the lag behind the card's passthrough went from about 28 ms to about 22 ms (see `docs/LATENCY.md`)
- **Ways back to the previous behavior**: set "Open video with" to "Media Foundation" to use the previous path. Set the environment variable `CAPTURECARD_VIEWER_RENDERER=glow` to render with OpenGL. On machines without a DirectX 12 capable GPU the app falls back to OpenGL automatically
- **Color range and picture adjustments now work with MJPEG / RGB24**. If blacks look crushed, set the color range to "Full"
- The exe grew from about 10.6 MB to about 14.3 MB (DirectX 12 rendering components)

### 変更

- 「映像の開き方」が「自動」のとき、まず DirectShow で開き、DirectShow の一覧に無いか開けなければ Media Foundation で開くようにした（オーディオ入力に映像デバイスの音声を選んでいるときは、DirectShow で開けなくても DirectShow のまま）。Media Foundation と DirectShow の両方に出るキャプチャーボードは DirectShow で開くと表示の遅れが短い（Live Gamer EXTREME 3 で約 32ms → 約 25ms）。今までどおり Media Foundation で開きたいときは「映像の開き方」を「Media Foundation」にする（#490）
- 画面の描画を OpenGL から DirectX 12（フリップモデル、垂直同期あり）に変えた。フルスクリーンで Windows の合成を通らずに画面へ出せるようになり、描いてから画面に出るまでの遅れが平均で約 2ms、ばらつきの大きいときで 4〜8ms 短くなる（PresentMon での計測）。DirectX 12 に対応した GPU が無い環境では今までどおり OpenGL で描く。環境変数 `CAPTURECARD_VIEWER_RENDERER=glow` で OpenGL に戻せる。どちらで描いているかは統計 OSD（情報表示）の「描画」の行に出る。描画の部品が増えたので、exe が約 10.6MB から約 14.3MB になった（#492）
- 「映像の開き方」の「自動」が DirectShow を先に試すようになったこと（#490）と描画の DirectX 12 化（#492）を合わせて、パススルーに対する表示の遅れが約 28ms から約 22ms になった（1080p60、Live Gamer EXTREME 3、同じ機材・同じ測り方。`docs/LATENCY.md`）

### 修正

- フォーマットが MJPEG / RGB24 のとき、色レンジと映像調整（明るさ・コントラスト・彩度）が効かなかったのを直した。色レンジがリミテッドなら黒の浮きが取れる。MJPEG / RGB24 で黒が潰れて見える場合は色レンジを「フル」にする。色空間は MJPEG / RGB24 では引き続き効かない（#472）

## [1.5.0] - 2026-10-10

1.4.0 以降の変更をまとめたバージョン。設定ファイルは 1.4.0 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **映像の遅延をさらに減らした**: YUY2 の映像を GPU（シェーダー）で RGB に変換するようにし、届いてから画面に出るまでの待ちと CPU の負荷を減らした。実機（1080p60、Live Gamer EXTREME 3）でパススルーに対する遅れは約 33ms から約 28ms に（`docs/LATENCY.md`）。色は今までと同じ
- **「映像の変換」の設定**: 「デバイス設定」タブで 自動 / GPU / CPU を選べる。自動では、GPU で変換できないとき・ソフトウェア描画のとき・描画が遅いときに CPU の変換へ自動で戻る（戻るのは 1 回だけで、勝手に GPU へ戻って映像が途切れることはない）。どちらで変換しているかは統計 OSD と「接続状態」タブに出る

<hr>

All changes since 1.4.0. Config files from 1.4.0 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **Even lower video latency**: YUY2 video is now converted to RGB on the GPU (in a shader), cutting both the wait from arrival to the screen and the CPU load. On real hardware (1080p60, Live Gamer EXTREME 3) the lag behind the card's passthrough went from about 33 ms to about 28 ms (see `docs/LATENCY.md`). Colors are unchanged
- **"Video conversion" setting**: choose Auto / GPU / CPU on the Device tab. In Auto, the app falls back to CPU conversion when the GPU cannot convert, when rendering is in software, or when drawing is too slow. The fallback happens once and never switches back on its own, so the picture does not stutter. The stats overlay and the Status tab show which one is in use

### 追加

- 設定ダイアログの「デバイス設定」タブに「映像の変換」（自動 / GPU / CPU）を足した。設定ファイルでは `[video] convert`。プリセットには含めない（#456）

### 変更

- YUY2 の映像を GPU（シェーダー）で RGB に変換するようにした。映像の色は CPU で変換していたときと同じで、届いてから画面に取り込むまでの待ちと CPU の負荷が減る。GPU で変換できないとき・ソフトウェア描画のとき・描画が遅いときは、自動で CPU の変換に戻る（戻るのは 1 回だけで、自動では GPU へ戻らない）。どちらで変換しているかは統計 OSD の「デコード」の行と「接続状態」タブに出る（#456）

## [1.4.0] - 2026-10-04

1.3.0 以降の変更をまとめたバージョン。設定ファイルは 1.3.0 のまま読める。**1.2.1 以降はアプリ内の「更新する」でこのバージョンへ更新できる。**

- **「リプレイを保存」**: 録画を始めなくても、リプレイバッファに溜まっている直近の分（既定 30 秒、最大 5 分）だけを MP4 に保存できる。右クリックメニューとホットキーから
- **映像の遅延を減らした**: 映像が届いたその場で描き始めるようにし、届いてから画面に取り込むまでの待ちを平均 8ms から 5ms に縮めた。実機（1080p60、Live Gamer EXTREME 3）でパススルーに対する遅れは約 38ms から約 33ms に。測り方と他のアプリとの比較は `docs/LATENCY.md`
- **修正**: Media Foundation で開くデバイスで、選んだフォーマット（MJPEG / RGB24 / NV12）で開かれない・対応形式が取れない・取れなかった形式が選択肢に出る不具合、右クリックメニューが不要にスクロールになる不具合
- 統計 OSD と「接続状態」タブに「表示までの遅れ」を出すようにした（遅延を調べるための情報）

<hr>

All changes since 1.3.0. Config files from 1.3.0 load as they are. **From 1.2.1 or later, use "Update" inside the app to update to this version.**

- **"Save replay"**: saves just what is in the replay buffer (30 seconds by default, up to 5 minutes) to an MP4 without starting a recording, from the right-click menu or a hotkey
- **Lower video latency**: the app now starts drawing as soon as a frame arrives, cutting the wait from arrival to the screen texture from 8 ms to 5 ms on average. On real hardware (1080p60, Live Gamer EXTREME 3) the lag behind the card's passthrough went from about 38 ms to about 33 ms. See `docs/LATENCY.md` for the method and a comparison with other apps
- **Fixes**: with devices opened through Media Foundation, the chosen format (MJPEG / RGB24 / NV12) was not used, supported formats could fail to load, and formats that failed to load were still listed; the right-click menu scrolled when it did not need to
- The stats overlay and the Status tab now show "Display latency" (diagnostic information for investigating latency)

### 追加

- 録画を始めずに、リプレイバッファに溜まっている分（直近 N 秒）だけを MP4 に保存する「リプレイを保存」を、右クリックメニューとホットキーに足した（#438）
- 映像遅延の実測と測り方をまとめた `docs/LATENCY.md` を足した。1080p60、AVerMedia Live Gamer EXTREME 3 で、パススルーの表示に対して 1.3.0 は約 38ms、この版は約 33ms。他のアプリとの比較と、試して効果が無かったもの（`MF_LOW_LATENCY`、wgpu）の記録もある（#453、#456）
- 統計 OSD（情報表示）と「接続状態」タブの映像の欄に「表示までの遅れ」（映像が届いてから画面のテクスチャを更新するまでの、直近 1 秒の平均と最大）を出すようにした（#455）

### 変更

- 映像が届いてから画面に取り込むまでの待ちを減らした。届いたその場で描き始めるようにし、描画が追いつかずに表示されないフレームも減らした（#459）
- exe のプロパティの Copyright の年を 2025-2026 にした

### 修正

- 「(DirectShow)」の付かないデバイスで、フォーマットに MJPEG / RGB24 を選んでも YUY2 で開かれていたのを、選んだ形式で開くようにした。NV12 も選べるようにし、RGB24 が選択肢に出なかったのも直した。選んだ形式で開けないときは YUY2 で開き、「接続状態」タブにその旨を出す（#81）
- 「(DirectShow)」の付かないデバイスのうち、YUY2 を出さないものや 640x480 に対応しないもので、設定画面の対応形式（フォーマット・解像度・フレームレートの選択肢）の取得に失敗していたのを直した（#442）
- 「(DirectShow)」の付かないデバイスで、対応形式を取得できなかった形式が既定の組み合わせで選択肢に出ていたのを、取得できた形式だけを出すようにした。どの形式も取得できなかったときは既定の一覧を出し、設定画面にその旨を出す（#446）
- 右クリックメニューが、ウィンドウの高さが足りていてもスクロールになっていたのを直した。足りるときは全項目をスクロールなしで出し、足りないときは今までどおりサブメニューへ折りたたむ（#448）

## [1.3.0] - 2026-10-03

1.2.1 以降の変更をまとめたバージョン。設定ファイルは 1.2.x のまま読める（新しい項目は既定値で始まる）。**1.2.1 からはアプリ内の「更新する」でこのバージョンへ更新できる**（1.2.0 からは手動で。リリースページから `capturecard_viewer.exe` をダウンロードして置き換える）。

- **DirectShow の実機対応**: AVerMedia GC551 などベンダーのドライバーで動くキャプチャーボードが映るようにした。「映像の開き方」が「自動」なら、Media Foundation で開けないときに DirectShow で開き直す。DirectShow で開くとき、初回と設定の解像度がボードに無いときは入力信号の解像度で開く（「Signal Out of Range」などの警告画面を防ぐ）。fps の選択肢には実際に届く fps を出す
- **「[映像デバイスと連動]」の音声入力**: Windows の音声入力に音が出ないボードでも、映像デバイスが受け取っている音声（HDMI の音声など）を映像デバイスの音声ピンから取って鳴らせる。「オーディオ入力デバイス」の先頭の項目で選ぶ。設定ファイルが無い初回の起動では、使えれば自動で選ばれる。録画にも入る
- **録画**: 映像と音声を H.264 / AAC の MP4 に録る（右クリックメニュー・ホットキー・設定画面の「録画」タブ）。録画を始めた直前の分（既定 30 秒、最大 5 分）も先頭に入れるリプレイバッファ、長く録っても音声が映像からずれていかないドリフト補正、映像と音声のずれを -200〜+200ms で補正する設定
- **自動更新の堅牢化と依存の更新**: ダウンロードが止まっても「キャンセル」がすぐ効く、`https://` 以外へのリダイレクトを辿らない、差し替えに失敗しても exe を失わない、pre-release の Release が正式版の通知を妨げない。eframe / egui 0.36、cpal 0.18 ほかへ更新した（設定画面の見た目が少し変わる）
- **修正**: 設定ファイルの保存を一時ファイル経由の置き換えにして壊れにくくした、音声パススルーの遅延とドリフト補正、最小化中に閉じられない、最大化の状態が次回に戻らない、映像が出ないときの文言が見えない、ほか多数

<hr>

All changes since 1.2.1. Config files from 1.2.x load as they are (new settings start at their defaults). **From 1.2.1, use "Update" inside the app to update to this version** (from 1.2.0, update manually: download `capturecard_viewer.exe` from the releases page and replace the exe).

- **DirectShow on real hardware**: capture cards that run on vendor drivers, such as the AVerMedia GC551, now show a picture. With "Open video with" set to Auto, a device that Media Foundation cannot open is reopened with DirectShow. When opening with DirectShow on first launch, or when the configured resolution is not offered by the card, the input signal's resolution is used (avoiding warning screens such as "Signal Out of Range"). The fps choices list the fps actually delivered
- **"[Linked to video device]" audio input**: even with cards that expose no Windows audio input, the audio the video device receives (such as HDMI audio) can be played from the video device's audio pin. Pick the first item of "Audio input device". On first launch without a config file it is selected automatically when available. It is also recorded
- **Recording**: records video and audio to MP4 (H.264 / AAC) from the right-click menu, a hotkey, or the new Recording tab in Settings. A replay buffer puts the footage from just before you start (30 seconds by default, up to 5 minutes) at the beginning of the file, drift correction keeps the audio from drifting away from the video in long recordings, and an A/V offset setting shifts the recorded audio by -200 to +200 ms
- **Sturdier auto-update and dependency updates**: "Cancel" works immediately even when a download stalls, redirects to anything other than `https://` are not followed, a failed swap no longer loses the exe, and a pre-release no longer hides the stable release from the update check. Updated to eframe / egui 0.36, cpal 0.18 and more (the settings window looks slightly different)
- **Fixes**: config files are saved through a temporary file and are harder to corrupt, audio passthrough latency and drift correction, the window could not be closed while minimized, the maximized state was not restored, the message shown when there is no video was off-screen, and many more

### 追加

- 映像と音声の録画（H.264 + AAC の MP4）。右クリックメニューの「録画を開始 / 停止」とホットキー「録画の開始・停止」で操作し、録画中は映像の右上に赤い丸と経過時間が出る。音声は音声入力の音を AAC（48kHz 2ch）で入れ、音量・ミュート・パススルーの設定は録画に効かない。設定画面に「録画」タブ（保存先・ファイル名・ビットレート・ハードウェアエンコーダ・音声の有無と音声のビットレート）を追加。情報表示をオンにすると、録画中は経過時間・書いた枚数・捨てた枚数・エンコーダと、音声の状態（揃えるために足した無音・削った長さ・リングの溢れ）の行が出る
- 録画のリプレイバッファ（さかのぼり録画）。「録画」タブで ON にすると、録画を始めたときに直前の映像と音声（既定 30 秒、5 秒〜5 分）もファイルの先頭に入る。ON のあいだは録画していなくてもエンコーダが動き、直近の分をメモリに持つ（映像 8000kbps で 5 分なら約 300MB。ビットレートに比例）。既定は OFF
- 録画の映像と音声のずれの補正。「録画」タブの音声の欄で、録画の音声を -200〜+200ms ずらせる（既定 0。正で音声を遅らせ、負で早める。負では録画の先頭の音声がその分削られる）。リプレイバッファにも効く
- ホットキーに Tab、Backspace、Insert、Delete、Home、End、PageUp、PageDown、矢印キーを割り当てられるようにした。Tab や矢印キーを修飾キーなしで割り当てると、組み合わせをすすめる注意書きが出る
- 開発者向け: 環境変数 `CAPTURECARD_VIEWER_CONFIG_DIR` にフォルダの絶対パスを指定すると、設定ファイルとログをそのフォルダに置く。`%AppData%` の設定に触らずに試せる。ログの先頭に使っている設定ファイルのパスが出る
- 設定画面の「接続状態」タブの音声の欄に、音声入力がバッファの満杯で捨てたフレーム数（「満杯で捨てた: N フレーム」）と、WASAPI が知らせた音声入力の取りこぼしの回数（「入力の取りこぼし: N 回」）を出すようにした。音飛びの原因がアンダーラン（出力の不足）か入力の溢れかを見分けられる
- 開発者向け: フェイクデバイスのシナリオ（`CAPTURECARD_VIEWER_FAKE_SCENARIO`）に `reopen-fail:<秒>` を追加。`disconnect:<秒>` で途絶えたあと、指定秒数は開き直しに失敗し続け、USB を抜いたままの状態を再現できる
- 映像デバイスが受け取っている音声（WASAPI に出ない機種の HDMI の音など）を鳴らせる。設定画面のデバイス設定タブで、オーディオ入力デバイスの先頭にある「[映像デバイスと連動] 映像デバイスの名前」の項目を選ぶ（映像デバイスから音声を受け取れないと分かっているときは灰色になり、ポインターを重ねると理由が出る）。項目は設定画面で選んでいる映像デバイスのもので、映像デバイスを選び直すと「適用」の前でも入れ替わる（音声の選択は自分で項目を選ぶまで変わらない）。この項目を選ぶと、映像の開き方が「自動」なら映像も音声を受け取れる開き方で開く。設定ファイルが無い初回の起動では、映像デバイスから音声を受け取れれば自動でこれが選ばれる。録画にもこの音が入り、情報表示の音声の行に「（映像デバイスの音声）」が付く
- 開発者向け: フェイクデバイスのシナリオ（`CAPTURECARD_VIEWER_FAKE_SCENARIO`）に `audio-pin` を追加。フェイクの映像デバイスが音声ピンを持ち、オーディオ入力デバイスの先頭の項目（「[映像デバイスと連動]」とフェイクの映像デバイスの名前）で正弦波が鳴る
- 開発者向け: 実機テスト用の映像源（テストパターンの動画）を作る `scripts/make-testpattern.sh`
- `docs/design/recording.md` — 録画とリプレイバッファの設計
- `docs/design/directshow-audio.md` — DirectShow の映像デバイスの音声ピンから音声を取り込む設計（WASAPI に音声が出ない機種向け）

### 修正

- 最小化しているときに `taskkill`（`/F` なし）で閉じる要求を送っても終了せず、要求が捨てられていた。最小化中でも終了し、設定も保存するようにした
- ウィンドウを最大化したまま終了すると、次回は最大化でないウィンドウが画面いっぱいの大きさで左上に少しはみ出して出ていた。最大化で起動し、最大化を解除すると最大化する前の位置と大きさに戻るようにした
- 自動更新の確認とダウンロードで、`https://` からのリダイレクト先が `http://` でも辿っていた。辿らずに失敗するようにした
- 「その他」タブの「設定を書き出す」が選んだファイルへ直接書いていたため、書き込み中にアプリが止まると壊れたファイルが残ることがあった。一時ファイルへ書いてから置き換えるようにした
- 設定の保存と書き出しで、保存先の隣にもともと `<ファイル名>.tmp` という名前のファイルがあると、それを上書きして消していた。一時ファイルを重ならない名前で作り、自分で作ったものだけを消すようにした
- 音声の出力デバイスが無い・開けないとき、スクリーンショットの効果音が黙って鳴らなかった。トーストで知らせるようにした。あわせて、撮影のたびに効果音のデータを丸ごと複製していたのをやめた
- スクリーンショットの効果音を鳴らせないとき（ファイルを読めない・音声の出力先を開けない）の通知が「スクリーンショットを出力できません」になっていた。画像は保存できているので「効果音を再生できません」に改め、設定画面の「接続状態」タブにも効果音の欄（失敗があるときだけ）を出すようにした
- フェイクデバイス（`CAPTURECARD_VIEWER_FAKE_DEVICES`）で動いているときの知らせを、起動直後のトースト（接続失敗の表示に隠れて見えなかった）から映像エリア上端の常設の帯に変えた
- 映像が出ていないときに映像エリアの中央へ出るはずの文言（「デバイスが接続されていません」などと、その理由）が、画面の外に置かれて表示されていなかった
- 情報表示（統計）・フェイクデバイスの帯・録画中の印が設定ダイアログの上に重なり、ダイアログの文字が読めなかった。ダイアログの下に描くようにした
- リプレイバッファ: 60fps 以外（30fps など）の機器で映像が途切れると、溜めていた分を捨てて溜め直していた。切断の直前もさかのぼって録画できるようにした
- リプレイバッファ: ハードウェアエンコーダ（Intel QSV / NVENC / AMF など）が最初のフレームから失敗すると、ソフトウェアエンコーダへ切り替えずに「リプレイバッファを使えない」で止まることがあった。リプレイバッファを使わない録画と同じくソフトウェアで作り直すようにした
- リプレイバッファ: 保存先の空きが「溜めた分 + 500MB」より少ないと、録画を始めずに知らせるようにした。これまでは書き出しの途中で満杯になり、再生できない MP4 が残ることがあった。キーフレームの間隔の指定を守らないエンコーダで、溜める分が際限なく増え、録画も始まらないことがあった問題にも備えた
- 設定の初期化（または入力デバイスの書かれていない設定ファイルの読み込み）のあと「適用」すると、Windows の既定の入力（ノート PC なら内蔵マイク）を開き、その音がスピーカーから出ていた。入力デバイスが選ばれていないときは音声を開かず、「接続状態」タブと通知でその旨を出すようにした
- 設定の初期化（または映像デバイスの書かれていない設定ファイルの読み込み）のあと「適用」しても、前の映像デバイスの映像が映り続け、設定の表示だけが「未選択」になっていた。映像デバイスが選ばれていないときは映像を止め、映像エリア・「接続状態」タブ・通知でその旨を出すようにした
- 音声パススルーで、音声が一瞬途切れたときや入力側の音が溜まりすぎたときに、2ch の左右が入れ替わったまま音声を開き直すまで戻らないことがあった
- 音声パススルーで、「音声バッファ」の長さが遅延として効いていなかった（200ms にしても最初に溜まるのは 50ms 前後で、20ms では満杯から始まっていた）。入出力の形が揃っている組み合わせ（48kHz 2ch 同士など）にはクロックドリフト補正が無く、長時間流すと遅延が延び続けるか一定の間隔で途切れることがあった。出力はバッファの長さまで溜まってから鳴らし、揃っている組み合わせにも補正を掛け、補正は数秒間の平均の水位で決めるようにした。「接続状態」タブのリサンプル比とバッファ水位は、揃っている組み合わせでも出る
- 自動更新で exe の差し替えにも元の exe の復元にも失敗したとき、ダウンロード済みの新しい exe まで消してしまい、元の名前に exe が無くなることがあった。新しい exe を元の名前へ置くか、置けなければ残し、`.old` / `.new` の場所を画面で案内するようにした
- 設定画面を開いたまま「適用」を 2 回押すと、その間にホイールや右クリックメニューで変えた音量・アスペクト比の維持・自動再接続（と更新の通知で飛ばしたバージョン）が 1 回目の適用の値へ巻き戻ることがあった。逆に、設定画面で開いたときの値へ戻して適用しても反映されないことがあった
- デバイスの自動再接続を切っているときに音声デバイスが止まっても、通知が出ず「接続状態」タブが接続中のままだった。止まった音声を閉じ、通知と「接続状態」タブで知らせるようにした。あわせて、音声が一度エラーになったあと設定の変更などで正常に開き直せていても、数秒後にもう一度開き直して音が途切れることがあったのを直した
- 録画: 解像度の変化や空き容量不足で録画が途中で止まったファイルは、音声が映像より短くなっていた（音声デバイスが無いときは 0.2 秒ほど）。止めたときと同じく、音声を映像の終わりまで揃えてから閉じるようにした。大きさの変わったフレーム（書かずに捨てる）は映像の長さに数えず、音声もそこまでは揃えない
- 自動更新: exe や `SHA256SUMS.txt` の受け取りが止まると、「キャンセル」を押しても最大 10 分間は次の「更新する」を押せなかった。止まっていてもすぐキャンセルへ気づき、1 バイトも届かないまま 30 秒たったら時間切れで打ち切るようにした。受け取りの時間切れが「ダウンロードに失敗」ではなく時間切れとして出るようにした
- 自動更新: 差し替えに続けて失敗し、元の名前に exe が無く `.old` / `.new` だけが残った状態でもう一度「更新する」を押すと、元の exe（`.old`）を消してしまっていた。元の名前に exe が無いときは差し替えに進まず、`.old` の名前を戻せば起動できることを案内するようにした
- デバイスの切り替えに失敗したあとで元のデバイスへ戻すと、すぐには開き直さず、失敗したデバイスの再試行の間隔（最大 5 秒）を待ってから開いていた。映像と音声の両方。戻したらすぐ開くようにした
- 設定ファイルの保存中に強制終了や電源断が起きると、ファイルが空になり、次の起動で全ての設定（プリセット・ホットキー・デバイス名）が黙って既定値に戻ることがあった。保存を一時ファイル経由の置き換えにし、空のファイルは `.bak` へ退避してから既定値で起動するようにした。保存に失敗し続けるときは、画面下部に 1 度だけ知らせ、再試行の間隔を最大 1 分まで伸ばす（以前は 2 秒ごとにログへエラーを書き続けていた）
- 幅が奇数の解像度など、Media Foundation の経路で YUY2 の高速パスを使えずデコーダで RGB にするフレームの長さが解像度と合わないと、アプリが落ちることがあった。長いフレームは切り詰め、短いフレームは捨てて前の映像を出し続けるようにした
- 表示言語を英語にしているとき、録画のエンコーダの失敗と録画スレッドが止まったときのエラーに日本語が混じっていた。日本語のときも、更新のスレッドが結果を返さずに終わると英語の理由が「ダウンロードできない」として出ていた。どちらも表示言語の文言で出し、更新のほうは専用の文言にした
- 音声デバイスに繋がらず再試行している間、失敗していない側（キャプチャーカードを抜いたときの出力など）の対応設定まで毎回問い合わせ直し、そのあいだ映像の監視と再試行も止まっていた。失敗した側だけ問い合わせ直すようにした
- 「映像の開き方」が「自動」（既定）のとき、Media Foundation と DirectShow の両方に出るのに Media Foundation では開けないキャプチャーボード（AVerMedia GC551 など）が、映らないまま再試行を繰り返していた。Media Foundation で開けなければ DirectShow で開き直すようにした。対応形式の選択肢も DirectShow 側のものになり、どちらで開いたかは「接続状態」タブに出る
- 入力信号と違う解像度で開くと警告画面（「Signal Out of Range」）を送ってくるキャプチャーボード（AVerMedia GC551 など）が、初回起動では既定の 1280x720 で開くため映らなかった。DirectShow で開くとき、初回（設定ファイルが無いとき）と設定の解像度がボードに無いときは、ボードが教える解像度（多くは入力信号の解像度）で開き、その解像度を設定に残すようにした。設定画面で別のデバイスからこのボードへ切り替えたときも、その解像度を選ぶ。解像度を自分で選んでいるときは変えない（警告画面が出たら `docs/TROUBLESHOOTING.md` の「「Signal Out of Range」などの警告画面が映る」を参照）
- DirectShow で開くキャプチャーボードのうち fps を範囲で受け付けるもの（AVerMedia GC551 など）で、範囲の中の fps を指定すればそのまま開くようにした。設定画面の fps の選択肢には、実際に届く fps（ボードが教える、入力信号の fps）だけを出す（どの fps で開いてもボードは入力信号の fps で送ってくるため）。選択肢に無い fps を設定ファイルに書いた場合も、範囲の中ならその値で開く（届く fps は入力信号の fps のまま）
- 録画: 長く録ると、音声が映像から少しずつずれていくことがあった。キャプチャーボードの音声の時計と PC の時計のわずかな差と、キャプチャーボードが音声を一瞬（0.2 秒未満）落としたときのずれが、録画の終わりまで残っていた（AVerMedia GC551 で、落とした分が溜まって 10 分で約 0.5 秒）。録画の音声を PC の時計へ合わせ、落とした分も数秒〜数十秒で戻すようにした

### 変更

- このアプリが前面にあるとき、ホットキーに割り当てた Tab / Escape / 矢印キーで画面のフォーカスも動いていた（Tab で次のボタンへ移る、Escape で外れる）。ホットキーだけが効き、フォーカスは動かないようにした。テキスト欄に入力している間はこれまでどおり入力が優先される
- 音声パススルーで、音声入力と出力デバイスのサンプリングレートが違う組み合わせ（入力 48kHz・出力 44.1kHz など）では、レートの変換を Windows のオーディオエンジンが行うようになった（これまではアプリの線形補間）。設定画面のサンプリングレートの選択肢には、音声入力デバイスが対応するレートがそのまま並ぶ（音声の依存ライブラリ cpal を 0.18 へ更新したことによる）
- 設定ファイルが読めないときの通知に、壊れている位置（行と列）と理由が出るようにした（設定ファイルの場所と中身の書式は変わらない）
- 映像を表示している間の CPU 使用率を下げた。フレームごとに数 MB のメモリを確保し直していたのを、前のフレームのものを使い回すようにした（画面へのテクスチャの取り込み、キャプチャの受け口、リプレイバッファのエンコーダの出力）
- 録画中とリプレイバッファが ON の間の、カーネル側の CPU 使用率を下げた。エンコーダへ渡す映像のメモリをフレームごとに確保し直していたのを、エンコーダが手放したものを使い回すようにした
- 画面の部品のライブラリ（egui / eframe）を 0.26 から 0.36 へ更新した。設定画面や右クリックメニューのボタン・余白などの見た目が少し変わる
- 依存ライブラリを更新した（ringbuf 0.5 で RustSec の勧告 RUSTSEC-2026-0293 を解消、image 0.25、rfd 0.17、rodio 0.22 ほか）。設定ファイルの読み書きは confy を外して toml で直接行う（場所と書式は 1.2.x と同じで、1.2.x へ戻しても読める）
- Release: `v1.4.0-rc.1` のように `-` の付くタグは pre-release として出し、Latest にしない。pre-release が最新の Release として返り、正式版の更新が知らされなくなるのを防ぐ

## [1.2.1] - 2026-09-28

1.2.0 の不具合の修正と、配布物の整理。設定ファイルは 1.2.0 のまま読める。**1.2.0 の更新機能は旧名の exe しか探さないため、1.2.0 からこのバージョンへの更新は手動で（`capturecard_viewer.exe` をダウンロードして置き換える）。** 次のバージョン以降はアプリ内の「更新する」で更新できる。

- **配布物**: Release の添付は `capturecard_viewer.exe` と `SHA256SUMS.txt` の 2 つ。zip は付かない。exe の名前にバージョンを含めない
- **修正**: ホットキーに Escape を割り当てると一覧の表示が空になっていた。「映像の開き方」を DirectShow にしたとき、解像度・フォーマット・fps の選択肢が Media Foundation 側のままだった
- 開発者向け: フェイクデバイスで動いているとき「接続状態」タブにその旨を出す（起動直後のトーストは接続失敗の表示に隠れて見えないことがある。次のバージョンで直す）

<hr>

Fixes on top of 1.2.0 and a cleanup of the release assets. Config files from 1.2.0 load as they are. **The updater in 1.2.0 only looks for the old versioned exe name, so updating from 1.2.0 to this version is manual (download `capturecard_viewer.exe` and replace the exe).** From the next version on, use "Update" inside the app.

- **Release assets**: only `capturecard_viewer.exe` and `SHA256SUMS.txt`. No zip. The exe name no longer contains the version
- **Fixes**: assigning Escape as a hotkey left the key label blank. With "Video backend" set to DirectShow, the resolution / format / fps choices still came from Media Foundation
- For developers: the Connection tab says so when running on fake devices (the startup toast can be hidden by a connection error toast; fixed in the next version)

### 変更

- 開発者向けのフェイクデバイス（`CAPTURECARD_VIEWER_FAKE_DEVICES`）で動いているとき、起動直後のトーストと「接続状態」タブにその旨を出す
- Release の配布物を単体の exe（`capturecard_viewer.exe`）と `SHA256SUMS.txt` の 2 つにした。zip は付かない。exe をダウンロードして任意のフォルダに置けば使える
- Release の exe の名前を、バージョンを含まない `capturecard_viewer.exe` にした。ダウンロードした名前のまま使っても、アプリ内の更新のあとに古いバージョンの名前が残らない。アプリ内の更新はこの名前を探し、無ければ 1.2.0 のバージョン付きの名前を探す。**1.2.0 の更新機能はバージョン付きの名前しか探さないため、1.2.0 からこのバージョンへの更新は手動で（exe をダウンロードして置き換える）。** 次のバージョン以降はアプリ内の「更新する」で更新できる

### 修正

- ホットキー設定ダイアログで Escape を押しても割り当てられず、一覧のキーの表示が変わらなかった不具合を修正（「Escape」と出る）
- 映像の開き方を「DirectShow」にしたとき、解像度・フォーマット・fps の選択肢が Media Foundation 側のものになっていた不具合を修正（DirectShow 側の対応形式を出す。開き方を切り替えると選択肢を取り直す）

## [1.2.0] - 2026-09-27

1.1.0 以降の変更をまとめたバージョン。設定ファイルは 1.1.0 のまま読める。**このバージョンから自動アップデートが入るが、1.1.0 からの更新は手動で（zip を展開して exe を置き換える）。** 次のバージョン以降はアプリ内の「更新する」で更新できる。

- **自動アップデート**: 起動時に新しいバージョンを検知してダイアログで知らせ、「更新する」でダウンロード・照合・置き換え・再起動まで行う。設定画面の「その他」タブに「更新」の欄
- **英語表示**: 「言語（Language）」で 自動 / 日本語 / English。既定は Windows の表示言語に合わせる
- **DirectShow 対応**: OBS の仮想カメラなど Media Foundation に出ないデバイスを「(DirectShow)」付きで一覧に出す。「映像の開き方」（自動 / Media Foundation / DirectShow）の設定も追加
- **音声バッファ**の長さ（20〜200ms）を設定できるようにし、「接続状態」タブにリサンプル比・バッファ水位・アンダーラン回数を表示
- **ホットキー**: 他のアプリからキーを奪わない方式に変更。最小化中もミュート・音量が効く。「このアプリにフォーカスがあるときだけ反応する」を追加。前面にいるとき効かない不具合を修正
- **効果音**: 「既定に戻す」を追加、「テスト再生」が編集中の音を鳴らすように修正、読めないファイルを選んだときに通知
- キャプチャーボードが Windows 側からも見えないときに、その旨を「接続状態」タブとトーストで案内
- 開発者向け: 実機なしで動くフェイクデバイス（`CAPTURECARD_VIEWER_FAKE_DEVICES`）と、更新をテストする環境変数

<hr>

All changes since 1.1.0. Config files from 1.1.0 load as they are. **Auto-update ships in this version, but updating from 1.1.0 is manual (extract the zip and replace the exe).** From the next version on, use "Update" inside the app.

- **Auto-update**: checks GitHub Releases at startup, shows a dialog, and "Update" downloads, verifies (SHA-256), replaces the exe and restarts. New "Update" section in the Other tab of Settings
- **English UI**: "Language" setting with Auto / 日本語 / English. Default follows the Windows display language
- **DirectShow support**: devices that only exist in DirectShow (e.g. OBS Virtual Camera) are listed with a "(DirectShow)" suffix. New "Video backend" setting (Auto / Media Foundation / DirectShow)
- **Audio buffer** length (20–200 ms) is now configurable; the Connection tab shows resample ratio, buffer level and underrun count
- **Hotkeys**: no longer steal keys from other apps. Mute and volume work while minimized. New "Only when this app is focused" option. Fixed hotkeys not working while the app is in front
- **Screenshot sound**: "Restore default" button, "Test" now plays the sound being edited, and unreadable files are reported
- When the capture card is missing from Windows itself, the Connection tab and a toast say so
- For developers: fake devices (`CAPTURECARD_VIEWER_FAKE_DEVICES`) and environment variables to test the updater

### 追加

- 起動時に GitHub の Release へ新しい版があるかを確かめ、あればダイアログで知らせ、「更新する」で更新の適用までできるようにした。「更新する」を押すと、新しい版の exe をいまの exe と同じフォルダへダウンロードし、Release の `SHA256SUMS.txt` と照合してから、いまの exe と置き換えて再起動する。ダウンロード中も映像と音声は止まらず、進み具合（%）が出て「キャンセル」で止められる。exe を書き込めないフォルダ（Program Files など）に置いている場合や、新しい版に自動更新用のファイルが無い場合（v1.1.0 以前）は、その旨を出して「リリースページを開く」から手で更新してもらう。**失敗しても元の exe はそのまま残る。** 置き換えた前の版（`.old`）は次の起動で消す。「後で」は次の起動でまた知らせ、「この版は通知しない」はその版のあいだ知らせない。設定画面の「その他」タブに「更新」の欄を追加し、いまの版の表示、手動の「更新を確認」、新しい版があれば「更新する」、「リリースページを開く」と、「起動時に更新を確認する」「新しい版があれば起動時にダイアログで知らせる」（どちらも既定はオン）を置いた。問い合わせは裏で行うので、ネットワークにつながっていなくても起動は待たされない。確認できなかったときは理由を「更新」の欄に出す（「更新を確認」を押したときは画面下部にも出す）。プリセットには含まれない。開発者向けに、環境変数 `CAPTURECARD_VIEWER_UPDATE_CURRENT_VERSION`（比較に使う「いまの版」）と `CAPTURECARD_VIEWER_UPDATE_API_URL`（問い合わせ先。`file://` で JSON ファイルも読め、その中の資産もローカルのファイルにできる）で、新しい Release が無くても通知と更新を試せる。**指定しなければ無効**
- 設定画面のオーディオ設定に「音声バッファ」を追加した。入力から出力へ受け渡すリングバッファの長さを 20〜200ms のスライダーで選べる。小さいほど遅延が減るが、プチプチというノイズ（アンダーラン）が出やすくなる。最適な値は PC や機器によって違うため、これまで 50ms に固定していたものを選べるようにした。**既定は従来と同じ 50ms** なので、設定を引き継いだ場合の音の出かたは変わらない。変更が効くのは「適用」か「OK」を押したときで、そのとき音声だけが開き直る（映像は途切れない）。プリセットにも含まれる
- `GUARDRAIL.md` — してはいけないこと / 必ずすることだけを集めた一覧。理由は書かず、参照先だけを添えてある
- `docs/design/` — 設計判断の理由と経緯。ワーカースレッド、再接続、映像・音声、設定、ホットキーなどテーマ別に分けた 13 ファイル
- `docs/design/update.md` — 更新の確認と適用の設計（GitHub の Release API、確認のスレッド、設定、通知ダイアログ、ダウンロードと照合、`.old` / `.new` での置き換えと失敗時の戻し方、再起動）
- `AGENTS.md` — Claude Code 以外の AI エージェント向けの入口。`CLAUDE.md` / `GUARDRAIL.md` / `CONTRIBUTING.md` / `docs/design/` / `docs/ARCHITECTURE.md` と検証手順への道案内だけを持つ
- 設定画面の「接続状態」タブの音声の欄に、クロックドリフト補正のリサンプル比とリングバッファのバッファ水位を表示するようにした。入出力の形が揃っていて変換が要らない場合は「変換なし」と出す
- 音声のアンダーラン（出力が間に合わずプチプチというノイズになる現象）の回数を数えて表示するようにした。右クリックメニューの「情報表示」で出る統計と、設定画面の「接続状態」タブの音声の欄の両方に「アンダーラン: n 回」と出る。**「音声バッファ」をどこまで短くできるかを耳ではなく数で判断するためのもの。** 数えるのは音声を開いてからの累計で、デバイスを開き直すと 0 に戻る。音声を開いていない間は「アンダーラン: -」と出る
- 画面の表示を英語に切り替えられるようにした。設定画面の「その他」タブの「言語（Language）」で「自動」「日本語」「English」から選び、「適用」か「OK」を押すと再起動せずに設定画面・右クリックメニュー・画面上の表示（音量やミュートなど）・エラーの通知が切り替わる。**既定は「自動」で、Windows の表示言語が日本語なら日本語、それ以外なら英語で起動する。** 設定を引き継いだ場合も「自動」になるので、日本語の Windows ではこれまでどおり日本語で出る。ログの文言は日本語のまま変わらない。プリセットには含まれない
- DirectShow にしか対応していない映像デバイス（OBS の仮想カメラ、Media Foundation に出ない古いキャプチャーボードなど）を使えるようにした。設定画面のデバイス一覧に「(DirectShow)」付きで出る。Media Foundation と DirectShow の両方に出るデバイスはこれまでどおり Media Foundation で開くので、**今まで使えていたデバイスの動作は変わらない。** 受け取れる形式は YUY2 / NV12 / I420 / YV12 / MJPEG / RGB24 で、「(DirectShow)」のデバイスではフォーマットで選んだ形式のまま開く（色空間と映像調整が効くのは YUY2 / NV12 / I420 / YV12 のとき。NV12 / I420 / YV12 しか出さない一部の仮想カメラや古いボードも映る）。「(DirectShow)」のデバイスは、デバイスが知らせてくる場合は抜いた（止まった）瞬間に切断として扱い、3 秒待たずに再接続を始める
- 設定画面のデバイス設定タブに「映像の開き方」（自動 / Media Foundation / DirectShow）を追加した。Media Foundation と DirectShow の両方に出るデバイス（キャプチャーボードや Web カメラ）を DirectShow で開きたいときに「DirectShow」を選ぶ。**既定は「自動」で、これまでどおり名前に「(DirectShow)」が付いたデバイスだけを DirectShow で開く。** 選んだ方法の一覧に無いデバイスには接続できない（「自動」以外を選ぶと注意書きが出る）。変更は「適用」か「OK」で映像だけを開き直す。実際にどちらで開いたかは「接続状態」タブの映像の欄に「開き方」として出る。プリセットにも含まれる

- 開発者向け: 環境変数 `CAPTURECARD_VIEWER_FAKE_DEVICES=<台数>` を指定して起動すると、キャプチャーボードやオーディオデバイスの代わりにアプリ内のテスト用デバイス（カラーバーや単色の映像、正弦波の音声）で動くようにした。実機なしで表示・設定画面・切断からの自動復帰・スクリーンショットを確かめるためのもので、`CAPTURECARD_VIEWER_FAKE_SCENARIO` で映像の途絶（`disconnect:<秒>`）、接続の失敗（`fail:<回数>`）、音声ストリームのエラー（`audio-error:<秒>`）も起こせる。**指定しなければ無効で、これまでの動作は変わらない**

### 修正

- キャプチャーボードが Windows 側からも見えなくなった（USB が抜けた、デバイスマネージャーで「未接続」になった）とき、「見つからない」を繰り返すだけで、アプリの問題なのか接続の問題なのか分からなかった。設定のデバイスが Windows の一覧にも無い状態で 5 回続けて接続に失敗すると、トーストと設定画面の「接続状態」タブに「Windows 側にもデバイスが見えていない可能性があります。デバイスマネージャーで接続を確認してください」と出すようにした。あわせて、起動時と接続の失敗が続くときに、見えているデバイスの台数と名前（Media Foundation / DirectShow / 音声入力 / 音声出力）をログに残すようにした
- 設定画面のスクリーンショット設定タブにある説明 2 つ（出力先の下と保存形式の下）で、2 行目の頭に余分な空白が入って字下げされていた。1 行目と左端が揃うように直した
- 効果音に読み込めないファイルや音声として読めないファイル（拡張子だけ mp3 など）を選んだとき、何も知らせずに無音になっていた。「テスト再生」と「適用」の時点で理由をトーストに出すようにした。デコードできないファイルのまま撮影した場合は、これまでどおり無音になる
- ホットキーに割り当てたキーが、他のアプリを操作している間や最小化している間に、そのアプリへ届かなくなっていた問題を修正した。キーを横取りせずに押下を観測する方式へ変えたので、押したキーは他のアプリにもそのまま届く。あわせて設定画面の「ホットキー」タブに「このアプリにフォーカスがあるときだけ反応する」を追加した。**既定はオフで、これまでどおり他のアプリの操作中や最小化中も反応する。** オンにすると、このアプリが前面にあるときだけ反応する。他のアプリと同じキーでも割り当てられるようになり、これまで登録できなかった F12 も使える
- スクリーンショットの効果音を一度「クリア」すると、既定の効果音に戻す手段が「設定を初期化...」しか無かった。既定の効果音は実行ファイルに埋め込んであってファイルとしては配布していないため、ファイル選択からも選び直せなかった。設定画面のスクリーンショット設定タブの効果音の欄に「既定に戻す」ボタンを追加し、既定の効果音を使っているときは「既定（内蔵）」と表示するようにした。あわせて「クリア」は「効果音を鳴らさない」に改め、押したあとは「なし（効果音を鳴らさない）」と表示する（これまでは「未選択」）。どちらも他の項目と同じく「適用」か「OK」を押した時点で反映される
- 最小化している間、ホットキーのうち画面が要らないもの（デバイス再接続・音量を上げる / 下げる・ミュート切替）がその場で効くようにした。これまではウィンドウを元に戻すまで実行が持ち越され、音量を下げたつもりが鳴りっぱなし、といったことが起きていた。画面が要るもの（スクリーンショット・フルスクリーン切替・最前面表示の切替）は従来どおり復帰したときに実行するが、**最小化中に何度押したかをまとめて実行しない**ようにした。フルスクリーンなどの切り替えは押した回数が偶数なら実行せず（2 回押して元に戻したのと同じ扱い）、スクリーンショットは何回押しても 1 枚だけになる
- 設定画面のテキスト欄（プリセット名など）に入力している間、修飾キーなしの単キーをホットキーに割り当てていると、打った文字でそのホットキーも実行されていた問題を修正した。このアプリのテキスト欄に入力している間はホットキーが反応しない。他のアプリを操作している間はこれまでどおり反応する
- このアプリが前面にあるとき、ホットキーに割り当てたキーがこのアプリの画面操作にも効いていた問題を修正した。たとえば Escape を割り当てると、ホットキーと同時に右クリックメニューも閉じていた。割り当てたキーはこのアプリの画面操作には使われなくなる（他のアプリにはこれまでどおりそのまま届く）。設定画面のテキスト欄に入力している間は、これまでどおり入力が優先されてホットキーは反応しない
- このアプリのウィンドウが前面にある間、割り当てたホットキーが（Escape を含めて）どれも反応しなかった問題を修正した。他のアプリを操作している間は効いていた。あわせて、Tab キーを押したあとや設定画面のボタンを操作したあとに、テキスト欄へ入力していなくても「入力中」と扱われてホットキーが効かなくなることがあったのも直した。ホットキーが止まるのは、このアプリのテキスト欄に入力している間だけになる
- 設定画面のスクリーンショット設定タブの効果音の「テスト再生」が、編集中の効果音ではなく適用済みの効果音を鳴らしていた問題を修正した。ファイルを選び直したり「既定に戻す」を押したりした直後に押しても、「適用」するまで古い音が鳴っていた。今後は「適用」を押す前でも編集中の効果音を鳴らす。撮影で鳴る効果音は、これまでどおり「適用」か「OK」を押した時点で切り替わる

## [1.1.0] - 2026-09-21

1.0.6 以降の全変更をまとめた版。ミュート・プリセット・クリップボード出力・ボーダーレス表示・映像調整などの機能追加と、デバイスの切断復帰・設定画面・音声まわりの多数の修正を含む。設定ファイルは旧形式のまま読める（ホットキーは新しい `[hotkeys]` 節へ自動で移行する）。

### 追加

- ビデオ・オーディオ設定の組み合わせに名前を付けて保存できるようにした（プリセット）。複数のキャプチャボードを使い分ける場合や、同じボードで「低遅延優先 (720p60)」「画質優先 (1080p30)」を行き来する場合に使える。管理は設定画面の「その他」タブ（一覧からの読み込み・上書き保存・削除と、現在の設定を新しいプリセットとして保存）、切り替えは右クリックメニューの「プリセット」から行う。**プリセットに入るのはデバイス設定タブのビデオとオーディオだけ**（デバイス・フォーマット・解像度・FPS・色空間・色レンジ・映像調整と、入出力デバイス・サンプリングレート・チャンネル数・音声パススルー）。スクリーンショットの設定・ホットキー・ウィンドウまわりの設定は含まない。デバイスの自動再接続も含まないので、右クリックメニューで切り替えた状態が残る。名前は重複できない。追加・上書き・削除・読み込みは他の項目と同じく編集中の設定に対して行うので、「適用」か「OK」を押すまで反映されず「キャンセル」で取り消せる。プリセットを読み込んだあとに設定を手で変えると「名前（変更あり）」表示になり、右クリックメニューのチェックも外れる。切り替えると画面下部に「プリセット: 名前」が 1.5 秒表示される。切り替え前と同じ内容ならデバイスの開き直しは起きない。プリセットが 1 つも無いあいだ、右クリックメニューに「プリセット」は現れない。書き出した設定ファイルにはプリセットも含まれ、読み込みでも入る。**「設定を初期化...」ではプリセットは消えない**（作り溜めたものを捨てる操作ではないため）
- 日本語フォントのフォールバックを改善した。これまで `meiryo.ttc` 固定で、Meiryo が入っていない環境（Windows の言語パックを最小構成にした場合など）では日本語が豆腐（□）になっていた。Meiryo → Yu Gothic UI（Medium / Regular）→ Yu Gothic → MS Gothic → BIZ UDGothic の順に候補を探し、最初に見つかったものを使う。`%WINDIR%\Fonts` に加えてユーザー単位でインストールされたフォント（`%LOCALAPPDATA%\Microsoft\Windows\Fonts`）も見る。どれも見つからない場合は egui の既定フォントのまま起動する（豆腐にはなるが落ちない）
- 設定画面に「その他」タブを追加し、設定の書き出し・読み込み・初期化をできるようにした。PC を移るとき、設定をバックアップしたいとき、不具合を報告するときに使える。書き出すのは**動作中の設定**で、既定のファイル名は `capturecard_viewer-settings-YYYYMMDD.toml`。読み込みと初期化は編集中の設定を書き換えるだけなので、「適用」か「OK」を押すまで反映されず、「キャンセル」で破棄できる。**ウィンドウの位置とサイズは読み込まない**（画面構成の違う PC で書き出したファイルを読んでもウィンドウが画面外へ出ない）。初期化も位置とサイズは保つ。右クリックメニューで切り替える項目のうち、最前面表示・画面ドラッグ移動・情報表示・ミュート・ボーダーレス表示も、設定画面から変更できないため読み込みの対象外。初期化は押し間違い防止のため確認を 1 段挟む。解釈できない値が書かれたファイルは、その項目だけが既定値になり残りは読み込まれる。ファイルとして壊れている場合は何も変えずに理由を表示する。これまで設定を初期化するには `%AppData%` のフォルダを手で削除するしかなかった
- 設定画面のビデオ設定に「映像調整」（明るさ / コントラスト / 彩度）を追加した。いずれも -100〜100 のスライダーで 0 が無調整、「リセット」で 3 つとも戻る。色空間と色レンジを正しく合わせてもなお映像が暗い・色が薄い、といった機種ごとのクセを埋めるためのもの。調整は YUY2 → RGB の変換係数に畳み込むので画素ごとの処理は増えず（増えるのは 1 フレームにつき数回の係数の計算だけ）、変更した次のフレームから反映される（デバイスの開き直しは起きない）
- 設定画面のビデオ設定に「色空間」（自動 / BT.601 / BT.709）と「色レンジ」（リミテッド / フル）を追加した。色空間はこれまで解像度からの推定しかできず、SD で BT.709、HD で BT.601 を出すデバイスでは色がずれていた。色レンジはリミテッド（Y 16〜235）専用だったため、フルレンジ（Y 0〜255）で出すデバイスでは黒が潰れ白が飛んでいた。どちらも変更した次のフレームから反映され、デバイスの開き直しは起きない
- スクリーンショットの保存形式を JPEG と PNG から選べるようにした。JPEG は品質を 1〜100 で指定できる（既定は 90）。PNG は可逆なので、ゲーム画面の文字や細い線ににじみが出ない。拡張子も選んだ形式に合わせて `.jpg` / `.png` になる
- スクリーンショットの出力先を「ファイルに保存」「クリップボードにコピー」「両方」から選べるようにした。クリップボードへは圧縮せずそのままの画が入るので、撮ってすぐ Discord やチャットへ貼り付けられる。「クリップボードにコピー」だけを選んだ場合はファイルを作らない。既定はこれまでどおりファイルへの保存で、設定ファイルをそのまま引き継げる
- `CONTRIBUTING.md` — 不具合報告の入口、ビルドと検証、ブランチとコミット、バージョン番号と `CHANGELOG.md` の扱い、各ドキュメントの置き場所
- `CLAUDE.md` — Claude Code 向けのリポジトリの手引き
- `docs/ARCHITECTURE.md` — 目指すアーキテクチャと現状との差分
- `docs/BUILD.md` — ビルド手順と必要なツール
- `docs/MANUAL-TEST.md` — 実機での手動テストチェックリスト
- `.claude/skills/` — 命名規則とテスト方針
- `.claude/commands/cv/` — 計画・実装・レビュー・PR 作成の各コマンド
- 稼働中にデバイスが消えたことを検出するようにした。映像が 3 秒途切れると、止まった画を残さずに表示を戻し、デバイスを開き直す。USB を挿し直せば操作せずに映像と音声が戻る。音声は入出力ストリームのエラーで検出する
- 映像が出ていないときの表示を「デバイスは掴めているが信号が来ていない」と「デバイスそのものが見えていない」で分けた。前者は入力機器の電源やケーブル、後者は USB の接続を確認する、と切り分けられる
- 右クリックメニューに「デバイスの自動再接続」を追加した。上記の開き直しを切れる。切っても、止まった画が残り続けることはない。オン / オフの状態は設定に保存される（既定はオン）
- グローバルホットキーをスクリーンショット以外の操作にも割り当てられるようにした。フルスクリーン切替・最前面表示の切替・デバイス再接続・音量の上げ下げの 5 つが対象。設定画面のホットキー欄がアクションごとの一覧になり、行ごとにキーを設定・解除できる。既定で割り当てられているのは従来どおりスクリーンショットの F5 だけで、他は未設定から始まる
- 同じキーを複数のアクションに割り当てたときに、設定画面で警告するようにした。適用した場合は一覧で上にあるアクションだけが有効になる
- ホットキーの登録に失敗した場合、画面に通知を出し、設定画面のホットキー一覧にも理由を表示するようにした。これまではログにしか残らず、設定したのに効かない理由が画面から分からなかった
- デバイスに接続できない理由を画面に出すようにした。これまでは何が起きたかがログにしか残らず、映像が出ない理由をユーザーが知る手段が無かった。新しい失敗は画面下部中央に数秒表示し、映像が出ていない間はプレースホルダーの 2 行目にも理由を添える。同じ理由が続く間は 60 秒おきまでに間引くので、再接続を試している間に表示が出続けることはない
- 設定画面に「接続状態」タブを追加した。映像と音声それぞれについて、実際に開いたデバイス名・解像度・フォーマット・サンプリングレート・チャンネル数と、直近のエラーとその発生時刻を確認できる。設定画面で選んだ値とデバイスが実際に受け付けた値は食い違うことがあるため、確定した側を出している
- スクリーンショットの保存に失敗したときも画面に出すようにした。保存は別スレッドで行っているため、これまでは保存先に書き込めなくてもログにしか残らず、ホットキーを押しても何も起きないように見えていた。映像が表示されていない状態で撮ろうとした場合も同様に出る
- 右クリックメニューに「情報表示」を追加した。オンにすると映像の左上に実効 FPS、フレーム間隔のばらつき、RGB 変換にかかった時間、解像度とフォーマットを重ねて表示する。オン / オフの状態は設定に保存される
- ミュートを追加した。音量を 0% にする代わりに一時的に消音できる。**音量の値はミュート中もそのまま残るので、解除すれば元の音量で鳴り始める。** 切り替えは映像上のミドルクリック、右クリックメニューの「ミュート」、ホットキーの「ミュート切替」（既定は未設定）のいずれでも行える。切り替えると画面下部に「ミュート」／「ミュート解除（音量: N%）」が 1.5 秒表示される。ミュート中にホイールや音量ホットキーで音量を変えると、ミュートは解除される（これらの操作中は画面にミュートの表示が無く、解除しないと原因が分からないため）。右クリックメニューのスライダーでは解除せず、音量バーを灰色で描いて「効いていない」ことだけを示す。状態は設定に保存される

- 右クリックメニューに「タイトルバーを隠す」を追加した。タイトルバーと枠を消して映像だけを出せる。デュアルモニタでサブウィンドウとして置くときに装飾が邪魔にならない。隠している間の移動は映像部分のドラッグ、サイズ変更はウィンドウ端 8px ほどのドラッグ（四隅では斜め）で行う。**閉じるボタンが無くなるので、右クリックメニューに「終了」を追加した**（Alt+F4 も従来どおり使える）。隠すときに「画面ドラッグ移動」がオフだと、ウィンドウを動かす手段が無くなるため自動でオンにし、その旨を画面下部に 2 秒表示する。隠している間は「画面ドラッグ移動」をオフにできない。フルスクリーン中は元から装飾がないため切り替えられない。状態は設定に保存される（既定はタイトルバーあり）
- 右クリックメニューに「ウィンドウサイズをリセット」を追加した。既定の 1280x720 に戻す。タイトルバーを隠した状態で小さくしすぎて端を掴めなくなったときの復帰手段として使える
- 設定画面に「ホットキー」タブを追加した。これまでホットキーの一覧はスクリーンショット設定タブの中にあったが、フルスクリーン切替や音量操作などスクリーンショット以外のアクションも並ぶため、タブ名と内容が合っていなかった

### 変更

- ウィンドウを最小化している間も、デバイスの自動再接続が動くようにした。これまでは最小化中に USB を抜き差ししても、ウィンドウを元に戻すまで繋ぎ直さなかった
- 右クリックメニューが画面からはみ出して押せなくなることがあったのを直した。項目が増えて縦に長くなり、低い解像度やウィンドウを画面下端へ寄せた状態では、下のほうの項目が画面外へ出ていた。切り替え系の項目を「表示」（アスペクト比を維持・最前面表示・情報表示・タイトルバーを隠す）と「ウィンドウ」（画面ドラッグ移動・ウィンドウサイズをリセット）のサブメニューへまとめ、直下に残すのは音量・ミュート・フルスクリーン表示・デバイス再接続・デバイスの自動再接続・詳細設定・終了にした。加えて、メニューが画面の外へ出る位置で開いたときは画面内へ寄せ、それでも入りきらない高さのときはスクロールできるようにした。各項目の動作は変えていない
- 映像が届いていないときの CPU 使用率を下げた。これまでは映像の有無にかかわらず常に 60fps で描き直しており、デバイスを繋いでいない状態でも CPU を使い続けていた。映像が届いている間は従来どおり 60fps、途切れてからは 4fps、最小化中は 1fps まで落とす。実測（1 コアを 100% とする値）で、映像が出ていない状態が 6.4% から 1.0% に下がった。映像表示中は変わらない。映像が戻ったときは間隔を待たずにその場で表示を再開するので、表示の遅れは増えない
- 設定画面のオーディオのサンプリングレートとチャンネル数の選択肢を、**入力デバイスと出力デバイスの両方が対応する値だけ**にした。これまでは固定の一覧を出しており、デバイスが対応しない値も選べて、選んだ値と実際に開く値が黙って食い違っていた。選択肢が 1 つしか無い場合（Windows の共有モードではチャンネル数が通常こうなる）は操作できない状態にして理由を出す。入出力で共通の値が無い場合は両方を並べて警告する。保存済みの値が選択肢に無い場合は、実際に使われる値を添えて警告する
- オーディオデバイスの対応設定の取得を別スレッドで行うようにした。WASAPI ではこの列挙に実測 300ms 前後かかり、これまでは起動時とオーディオデバイスの変更時にその間アプリ全体が固まっていた。音声を開く処理にも取得済みの一覧を渡すようにしたので、接続のたびに列挙し直すこともない
- 入力と出力で同じサンプリングレート・チャンネル数に揃えられる場合は、揃えて開くようにした。これまでは入出力それぞれが独立に「希望値に最も近い値」を選んでいたため、揃えられる組み合わせでも別々の値で開かれ、再生速度とピッチがずれることがあった
- ビデオデバイスの対応形式（フォーマット・解像度・フレームレート）の取得を別スレッドで行うようにした。これまでは設定画面でビデオデバイスを切り替えるたびに、取得が終わるまでアプリ全体が固まっていた
- 起動時に、保存済みのビデオデバイスの対応形式を先に取得するようにした。これまではデバイスを切り替えたときしか取得しておらず、起動後に設定画面を開いても解像度やフレームレートの選択肢が出なかった
- 対応形式の取得に失敗した場合、設定画面に理由と「再取得」ボタンを表示するようにした。これまでは失敗しても何も表示されず、選択肢が既定値のまま出ていた
- JPEG で保存するときの品質を 75 から 90 に上げた。これまでは image クレートの既定値をそのまま使っており、文字や細い線に圧縮の跡が見えていた。ファイルはおよそ 2 倍になるが、設定画面から元の値に戻せる
- 起動してからデバイスに接続するまでを短くした。これまでは起動後 2 秒待ってからデバイスを開き始めていた。実測で、接続が終わるまでが 2.8〜3.0 秒から 0.7〜0.9 秒になった。映像が実際に映るのはその後で、起動から 1.1 秒ほどかかる（キャプチャーボードが最初の 1 枚を出すまでの時間で、こちらからは短くできない）
- デバイスに接続できない場合、繋がるまで自動で再接続を試み続けるようにした。間隔は 0.2 秒から徐々に広げ、最大 5 秒間隔になる。キャプチャーボードをあとから挿した場合も、操作せずに接続される
- ホットキー入力ダイアログを、開いた瞬間からキー入力を受け付け、修飾キー以外のキーが押されたら自動で確定して閉じるようにした。これまでは「キャプチャ開始」→キー入力→「OK」の 3 段階だった。ダイアログを開いている間はグローバルホットキーの登録をすべて一時解除するようにしたので、既に他のアクションへ割り当て済みのキーも押した瞬間に実行されることなく再割当てできる。押したキーが修飾キーだけ・他のアクションに割り当て済み・他のアプリと競合していて登録できない、のいずれかで受け付けられない場合は、ダイアログを閉じずに理由を赤字で表示する。ボタンは「キャンセル」だけになり、「クリア」は一覧側の「クリア」に一本化した

### 変更（設定ファイル）

- `[screenshot]` に出力先の項目 `destination`（`"file"` / `"clipboard"` / `"both"`）を追加した。**これまでの設定ファイルはそのまま読める。** 項目が無い場合は `"file"` として扱う
- `[ui]` に `muted`（既定 `false`）を追加した。項目が欠けている既存の設定ファイルはそのまま読め、ミュート解除の状態で起動する
- `[ui]` に `borderless`（既定 `false`）を追加した。項目が欠けている既存の設定ファイルはそのまま読め、タイトルバーがある状態で起動する。`borderless = true` と `enable_drag_move = false` を手で書いた場合は、起動時に `enable_drag_move` を `true` へ直す（そのままではウィンドウを動かせないため）
- ホットキーの保存場所を `[screenshot]` の `hotkey` から、独立した `[hotkeys]` セクションへ移した。**これまでの設定ファイルはそのまま読める。** 起動時に `hotkey` の値がスクリーンショットへ移り、次に保存した時点で古い項目は消える。新しい版で一度保存したあとに古い版へ戻すと、ホットキーは既定の F5 に戻る

### 修正

- 右クリックメニューを、ウィンドウの高さに応じて平らな一覧とサブメニュー構成の間で自動的に切り替えるようにした（Issue #137）。前回の対応（PR #146）でサブメニューへ折りたたんだところ、階層に隠れて操作性が落ちるという実機確認の指摘を受けたもの。メニューを開いた瞬間のウィンドウの高さで、平らな一覧（PR #146 より前と同じ並び）が収まるかどうかを見積もり、収まるときはそのまま、収まらないときだけ「表示」「ウィンドウ」のサブメニューにまとめる。判定はメニューを開いた瞬間に確定させ、開いている間は変えない
- 詳細設定（設定ダイアログ）が低い解像度・小さいウィンドウで画面からはみ出し、OK / キャンセル / 適用のボタン列が押せなくなることがあったのを修正した（Issue #137）。ダイアログそのものを画面内に収め、タブの中身をスクロール領域に入れることで、ボタン列は常にスクロール領域の外（画面内）に残るようにした。ホットキー入力ダイアログも同様に画面内へ収める
- USB を抜き差ししたあと、映像は自動で戻るのに音声が戻らない問題を修正した。原因は「設定のデバイスで 3 回続けて失敗したら Windows の既定のデバイスで開き直す」動作で、切断の直後は必ず 3 回失敗する（1.5 秒）一方、USB の再列挙には 10 秒以上かかるため、**PC のマイクを入力として掴んだ状態が接続成功として確定し、以後は設定のデバイスを試さなくなっていた**。副作用として、切断のたびに PC のマイクの音がスピーカーへ流れていた。**設定に書かれたデバイスで開けない場合、別のデバイスへは倒さず、戻るまで再試行を続けるようにした**（間隔は映像と同じく最大 5 秒）。この変更は起動時にも及ぶ。設定のデバイスが見つからないときに黙って別のデバイスを開くのは、音が出ないことより分かりにくい誤動作のため。繋がっていないことは設定画面の「接続状態」タブと画面の通知で分かる。あわせて、映像が途絶から復帰した時点で音声にも再接続を要求するようにした（同じ USB 機器なので同時に戻る）
- 入力と出力でサンプリングレートやチャンネル数が異なると音が崩れる問題を修正した。これまではリングバッファの値をそのまま出力していたため、入力 48000Hz・出力 44100Hz のような組み合わせでは再生速度とピッチがずれ、チャンネル数が違う場合はさらに崩れていた。揃えられない組み合わせでは線形補間でサンプリングレートを変換し、チャンネル数はモノラルと多チャンネルの間でアップ／ダウンミックスする。揃えられる組み合わせでは従来どおり変換を挟まない。なお、入出力のハードウェアクロックのずれ（長時間再生で効いてくる）の補正は入っていない
- 設定画面でホットキーをクリアして適用したあと、再起動すると既定の F5 に戻ってしまう問題を修正した。これまでは「未設定」を設定ファイルに書き残せず、項目が欠けているだけの状態と区別できなかった
- 設定に項目を追加したあとも、既存の設定ファイルを読めるようにした。これまでは項目が 1 つ増えるだけで、設定が全項目初期化される、または解像度やフレームレートの既定値が失われる状態だった
- 設定ファイルの読み込みに失敗した場合、読めなかったファイルを `.bak` として同じフォルダに残すようにした。これまでは何も残さずに既定値へ戻していた
- デバイスに接続できないとき、再接続を試みている間に画面が止まらないようにした。これまでは再試行のために最大 3.2 秒ぶん画面全体が固まっていた
- 設定画面でオーディオ出力デバイスだけを変更したときに、その変更が反映されるようにした。これまでは切り替えても古い出力先で鳴り続け、他の設定を変えるまで反映されなかった
- ウィンドウアイコンと既定の効果音を実行ファイルに埋め込むようにした。これまでは作業ディレクトリが実行ファイルの場所と異なると、アイコンが赤い四角になり、スクリーンショットの効果音が鳴らなかった。設定で選んだ効果音の相対パスも実行ファイルの置き場所を基準に解決するようにした
- 音声の出力を「既定のデバイス」にしているとき、Windows のサウンド設定で既定を切り替えても追従しない問題を修正した。cpal は WASAPI の既定デバイス変更通知（`IMMNotificationClient`）を公開していないため、開いたあとのストリームは古いデバイスのまま残っていた。数秒おきに Windows 側の既定デバイス名を確認し、実際に開いている名前と食い違っていれば再接続するようにした。設定ダイアログの開閉に関係なく動く。明示的にデバイスを選んでいる向きは対象外（既定を追う話であって、設定のデバイスを Windows の既定へ倒す話ではない）。入力デバイスは従来どおり起動時に列挙した先頭のデバイスへ自動で書き換えて確定させており対象外（未設定のままにすると、環境によっては内蔵マイクの音がスピーカーへ流れる。#134 参照）
- 入出力のサンプルレートが異なる組み合わせで長時間再生すると、クロックのわずかな差が積み重なりリングバッファが徐々に溜まる（遅延が増える）か枯れる（音が途切れる）問題を修正した（#132）。出力コールバックがリングバッファの水位を書き、デバイスワーカーが数秒ごとに目標水位（バッファ容量の半分）とのずれを見てレート比を ±0.1% の範囲で微調整する。揃っている組み合わせ（変換が要らない場合）は対象外

## [1.0.6] - 2025-08-23

### 追加

- 終了時にウィンドウの位置とサイズを保存し、次回起動時に復元するようにした

## [1.0.5] - 2025-08-20

### 追加

- 設定画面にビデオのフォーマット・解像度・フレームレートの項目を追加した
- 接続中のデバイスから対応する設定値を取得し、選択肢として表示するようにした。フォーマットを選ぶと対応する解像度が、解像度を選ぶと対応するフレームレートが絞り込まれる
- 設定画面にオーディオのサンプリングレートとチャンネル数の項目を追加した

### 変更

- 設定画面の反映タイミングを整理した。設定値の保存は OK ボタン押下時のみ、適用は 適用 または OK ボタン押下時に行う
- デバイス一覧をキャッシュして表示するようにした

## [1.0.4] - 2025-08-11

最初の公開リリース。

### 追加

- キャプチャーデバイスの映像表示
- 音声のパススルー再生
- 音量調整（0〜200%）。マウスホイールとコンテキストメニューから操作できる
- アスペクト比の維持切り替え
- 最前面表示の切り替え
- フルスクリーン表示の切り替え（ダブルクリック）
- 映像部分のドラッグによるウィンドウ移動
- グローバルホットキーによるスクリーンショット保存（既定 F5）
- スクリーンショットの保存先指定と効果音の設定
- 設定の永続化（`%AppData%\capturecard_viewer`）

---

## 記入の方針

- **ユーザーから見える変更を書く。** 内部のリファクタリングは、挙動が変わらないなら書かない
- 分類は 追加 / 変更 / 非推奨 / 削除 / 修正 / セキュリティ を使う
- 1.0.4 から 1.0.6 の内容は、当時のコミットの差分から事後的に再構成したもの。実際のリリース時点の記録ではない
