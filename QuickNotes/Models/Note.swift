//
//  Note.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/28/25.
//

import Foundation

struct Note: Identifiable, Equatable{
    let id: UUID
    var title: String
    var content: String
    var folderId:UUID?
    var tags:[String]
    var createAt:Date
    var updatedAt:Date
    
    
    init(
    id: UUID = UUID(),
    title:String = "Untitled",
    content:String = "",
    folderId:UUID? = nil,
    tags:[String] = [],
    createAt:Date = Date(),
    updatedAt:Date = Date()
    ){
        self.id = id
        self.title = title
        self.content = content
        self.folderId = folderId
        self.tags = tags
        self.createAt = createAt
        self.updatedAt = updatedAt
    }
    
    var preview: String {
        let lines = content.components(separatedBy: .newlines)
        let previewLines = lines.dropFirst().joined(separator: " ")
        return String(previewLines.prefix(100))
    }
}
