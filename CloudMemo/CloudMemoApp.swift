//
//  CloudMemoApp.swift
//  CloudMemo
//
//  Firebase の部品コース「Firestore」の最小アプリ。
//  メモを Google のサーバーに保存して、端末をまたいで読む。
//

import FirebaseCore
import SwiftUI

@main
struct CloudMemoApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
