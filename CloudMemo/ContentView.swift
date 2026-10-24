//
//  ContentView.swift
//  CloudMemo
//

import FirebaseAuth
import FirebaseFirestore
import SwiftUI

struct ContentView: View {
    @State private var memos: [Memo] = []
    @State private var draft = ""
    @State private var status = ""
    @State private var uid: String?

    private let db = Firestore.firestore()

    var body: some View {
        NavigationStack {
            List(memos) { memo in
                VStack(alignment: .leading) {
                    Text(memo.text)
                    Text(memo.createdAt, style: .time)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("クラウドメモ")
            .safeAreaInset(edge: .bottom) {
                VStack(spacing: 4) {
                    HStack {
                        TextField("メモを書く", text: $draft)
                            .textFieldStyle(.roundedBorder)
                        Button("保存") {
                            Task { await save() }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(draft.isEmpty || uid == nil)
                    }
                    Text(status)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.bar)
            }
        }
        .task {
            await signIn()
            listen()
        }
    }

    /// Firestore のルールで「本人だけ」にするために、まず匿名ログインしてユーザー ID をもらう
    private func signIn() async {
        do {
            let result = try await Auth.auth().signInAnonymously()
            uid = result.user.uid
            status = "ログインしました"
        } catch {
            status = "ログインできませんでした: \(error.localizedDescription)"
        }
    }

    /// 自分のメモの置き場。users/{uid}/memos の下に 1 件ずつ入る
    private var memosRef: CollectionReference? {
        guard let uid else { return nil }
        let user = db.collection("users").document(uid)
        return user.collection("memos")
    }

    /// 1 件のメモを書き込む（addDocument）。ID は Firestore が付ける
    private func save() async {
        guard let memosRef else { return }
        do {
            let memo = Memo(text: draft, createdAt: Date())
            try memosRef.addDocument(from: memo)
            draft = ""
            status = "保存しました"
        } catch {
            status = "保存できませんでした: \(error.localizedDescription)"
        }
    }

    /// メモの一覧を見張る（addSnapshotListener）。保存・削除があるたびに、新しい一覧が届く
    private func listen() {
        memosRef?
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    status = "読めませんでした: \(error.localizedDescription)"
                    return
                }
                // ドキュメントを Memo に変換する。形が合わないものは飛ばす
                memos = snapshot?.documents.compactMap { try? $0.data(as: Memo.self) } ?? []
            }
    }
}

#Preview {
    ContentView()
}
