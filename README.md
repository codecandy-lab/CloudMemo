# CloudMemo

CodeCandyTutor 実践「Firebase」コース（4 Firestore）の最小アプリ。
Firestore にメモを保存して読み出す（本人のメモだけ）。

## 動かすには
1. Firebase コンソールで iOS アプリを登録する（Bundle ID: `com.ticklecode.CloudMemo`）
2. ダウンロードした `GoogleService-Info.plist` を `CloudMemo/` フォルダに入れる（Xcode にドラッグ）
3. Xcode で ▶ 実行

plist が無いと起動時に止まります（`FirebaseApp.configure()`）。

このリポジトリに入っている `GoogleService-Info.plist` は、教材の撮影用の Firebase プロジェクトのものです。
自分のアプリを作るときは、自分の Firebase プロジェクトで登録してダウンロードした plist に差し替えてください。
教材で見せるコードは `CloudMemo/ContentView.swift` の 1 ファイルです。
