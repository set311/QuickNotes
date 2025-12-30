//
//  AppCoordinator.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class AppCoordinator : ObservableObject{
    
    @Published var folders: [Folder]
    @Published var notes: [Note]
    
    @Published var selectedFolder: Folder?
    @Published var selectedNote: Note?
    
    
    init(folders: [Folder] = [], notes: [Note] = []) {
        self.folders = folders
        self.notes = notes
    }
    
    var filteredNotes:[Note]{
        var result = notes
        if let folder = selectedFolder{
            result = result.filter({$0.folderId == folder.id})
        }
        return result
    }
    
    func selectFolder(_ folder: Folder?){
        self.selectedFolder = folder
        self.selectedNote = nil
    }
    
    func selectNote(_ note: Note?){
        self .selectedNote = note
    }
    
}

