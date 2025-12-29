//
//  Folder.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/28/25.
//

import Foundation

struct Folder: Identifiable, Equatable{
    let id:UUID
    var name:String
    var icon:String
    
    init(id: UUID = UUID(), name: String, icon: String = "folder") {
        self.id = id
        self.name = name
        self.icon = icon
    }
}
