# 右クリックメニュー

映像の上を右クリックすると、音量・ミュート、録画、表示の切り替え（縦横比、最前面、フルスクリーン、タイトルバー、ドラッグ移動、情報表示、自動再接続）、ウィンドウサイズのリセット、デバイス再接続、詳細設定、終了が並ぶメニューが出る。

## Sub-features

- `menu-open`: 右クリックでメニューが出る
- `menu-mute`: 「ミュート」でミュートを切り替える
- `menu-toggle`: 表示の切り替えのチェックボックス（例: 「情報表示」）
- `menu-settings`: 「詳細設定...」で設定ダイアログを開く
- `menu-hotkey-mute` / `menu-hotkey-volume`: 同じ操作をホットキーから

## How to get to it (user POV)

- 映像エリア（フェイクの帯や統計の上も含む）を右クリックする
- ミュート・音量はホットキー（`toggle_mute` / `volume_up` / `volume_down`）とマウスホイールでも操作できる

## Driving it with cv.ps1

Preconditions:

- 共通の前提のとおり起動している

- **開く。** `click -Right` を送る。`ui` の一覧に `CheckBox ミュート`、`Button 録画を開始`、`Button リプレイを保存（直近 10 秒）`、`CheckBox 情報表示`、`Button 詳細設定...`、`Button 終了` などが並ぶ
- **ミュート。** `ui -Name ミュート -Invoke`。`wait -Pattern 'ミュートをオンにした'` が返る。もう一度メニューを開いて押すと `ミュートをオフにした`
- **情報表示。** メニューを開き `ui -Name 情報表示 -Invoke`。`capture -Name stats` の左上に統計の枠が写る。**3 秒待ってから** `$rd\config\default-config.toml` の `show_stats_overlay` が `true` になったことを見る（この操作は結果をログへ出さないので、画像と設定ファイルが証拠になる）
- **音量（ホットキー）。** `key -Chord volume_down` を送る。設定ファイルの保存は変更から 2 秒ほどまとめて遅らせるので、**3 秒待ってから** `$rd\config\default-config.toml` の `[ui]` の `volume` が 100.0 から 90.0 になったことを見る（止めたあとなら `evidence\default-config.after.toml`）
- **詳細設定。** メニューを開き `ui -Name '詳細設定...' -Invoke`。`ui` の一覧に `Window 設定` とタブのボタンが出る（[設定ダイアログ](./settings-dialog.md)）

## Gotchas

- メニューの項目を押すとメニューは閉じる。続けて押すときは毎回 `click -Right` で開き直す
- 「終了」を押すとアプリが終わる。終わらせたいときも `stop` を使う（ログと設定の写しを `evidence\` へ残すため）
- `click` はマウスカーソルを動かし、ウィンドウを手前に出す。利用者が同じ PC で作業しているときは知らせてから使う
- 「最前面表示」を ON のまま残すと、利用者の画面を覆う。確かめたら OFF に戻す
