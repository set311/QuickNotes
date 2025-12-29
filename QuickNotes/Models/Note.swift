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
    var updateAT:Date
    
    
    init(
    id: UUID = UUID(),
    title:String = "Untitled",
    content:String = "No Content",
    folderId:UUID? = nil,
    tags:[String] = [],
    createAt:Date = Date(),
    updateAT:Date = Date()
    ){
        self.id = id
        self.title = title
        self.content = content
        self.folderId = folderId
        self.tags = tags
        self.createAt = createAt
        self.updateAT = updateAT
    }
}
