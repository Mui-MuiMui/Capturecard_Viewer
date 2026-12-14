# 設定ダイアログ

右クリックメニューの「詳細設定...」で開くダイアログ。「デバイス設定」「スクリーンショット設定」「録画」「ホットキー」「その他」「接続状態」のタブがあり、編集はドラフトに対して行われる。「適用」「OK」で実行中の設定と設定ファイルへ反映し、「キャンセル」で捨てる。

## Sub-features

- `dlg-open`: ダイアログを開いてタブを切り替える
- `dlg-apply`: 「適用」で設定ファイルへ反映する
- `dlg-cancel`: 「キャンセル」で編集を捨てる
- `dlg-status`: 「接続状態」タブに接続中のデバイスとフェイクの知らせが出る

## How to get to it (user POV)

- 右クリックメニューの「詳細設定...」

## Driving it with cv.ps1

Preconditions:

- 共通の前提のとおり起動している
- `click -Right` → `ui -Name '詳細設定...' -Invoke` でダイアログを開いた

- **タブを切り替える。** `ui -Name その他 -Invoke`。`ui` の一覧に `CheckBox 起動中はモニターをオフにしない`、`Button 設定を書き出す...`、`Button 設定を初期化...` などが出る。`capture -Name settings-other` に「その他」タブが写る
- **適用で反映する。** 「その他」タブで `ui -Name '起動中はモニターをオフにしない' -Invoke` のあと `ui -Name 適用 -Invoke`。数秒以内に `$rd\config\default-config.toml` の `prevent_display_sleep` が反転する（既定の `true` から `false`）
- **キャンセルで捨てる。** 同じチェックボックスを押してから `ui -Name キャンセル -Invoke`。設定ファイルの `prevent_display_sleep` は変わらず、ダイアログが閉じる（`ui` の一覧から `Window 設定` が消える）
- **接続状態。** 直前のキャンセルでダイアログが閉じているので、`click -Right` → `ui -Name '詳細設定...' -Invoke` で開き直してから `ui -Name 接続状態 -Invoke`。`ui` の一覧の先頭近くにフェイクデバイスの知らせが出る。`capture -Name settings-status` で接続中のデバイス名「Fake Camera 1」を確かめる

## Gotchas

- `ui` の一覧には見えている部分の要素だけが出る。スクロールの外にある項目は出ないことがある
- コンボボックスの選択肢は、コンボボックスを開くまで一覧に出ない。開いてから `ui` で一覧する
- 「設定を書き出す...」「設定を読み込む...」は OS のファイルダイアログを開く。この道具では操作できないので押さない
- 「更新を確認」はネットワークで GitHub へ問い合わせる。押さない
- 設定ファイルの反映は「適用」から数秒かかることがある。すぐに読まず、少し待つか `stop` のあとの `evidence\default-config.after.toml` で見る
