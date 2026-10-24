//
//  Memo.swift
//  CloudMemo
//

import FirebaseFirestore
import Foundation

/// Firestore の 1 件（ドキュメント）と、Swift の 1 つの値を対応させる
struct Memo: Identifiable, Codable {
    @DocumentID var id: String?     // ドキュメント ID。Firestore が自動で付ける
    var text: String                // メモの本文
    var createdAt: Date             // 作った日時
}
