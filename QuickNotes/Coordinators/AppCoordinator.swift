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
    
    @Published var searchQuery: String = ""
    
    
    
    init(folders: [Folder] = [], notes: [Note] = []) {
        self.folders = folders
        self.notes = notes
    }
    
    var filteredNotes:[Note]{
        
        var result = notes
        
        if let folder = selectedFolder{
            result = result.filter({$0.folderId == folder.id})
        }
        
        if !searchQuery.isEmpty{
            result = result.filter{
                note in
                    note.title.localizedCaseInsensitiveContains(searchQuery) ||
                    note.content.localizedCaseInsensitiveContains(searchQuery)
            }
        }
        
        return result.sorted{ $0.updatedAt > $1.updatedAt }
    }
    
    
    func selectFolder(_ folder: Folder?){
        self.selectedFolder = folder
        self.selectedNote = nil
    }
    
    func selectNote(_ note: Note?){
        self .selectedNote = note
    }
    
    
    func createNote(){
        let note = Note(
            title: "Untitled",
            content:"",
            folderId: self.selectedFolder?.id
        )
        
        self.notes.insert(note, at: 0)
        selectedNote = note
        
        searchQuery = ""
        
    }
    
    func deleteNote(_ note:Note){
        notes.removeAll{$0.id == note.id }
        
        if selectedNote?.id == note.id{
            selectedNote = nil
        }
    }
    
    func updateNote(content:String){
        
        guard var note = selectedNote else {return}
        
        note.content = content
        
        // Auto-generate title from first line
        let firstLine = content.components(separatedBy: .newlines).first ?? ""
        note.title = firstLine.isEmpty ? "Untitled" : String(firstLine.prefix(50))
        
        note.updatedAt = Date()
        
        if let index = notes.firstIndex(where:{$0.id == note.id}){
            self.notes[index] = note
        }
        selectedNote = note
    }
    
    
    func search(query:String){
        self.searchQuery = query
    }
    
    func clearSearch(){
        self.searchQuery = ""
    }
    
    
}

