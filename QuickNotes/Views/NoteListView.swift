//
//  NoteListView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct NoteListView: View{
    
    @State private var selectedId: String? = "1"  // Local state for now
    
    // Mock data for now
        let notes: [(id: String, title: String, preview: String, date: Date)] = [
            ("1", "Q1 Planning Meeting", "Discussed roadmap priorities and team allocations...", Date()),
            ("2", "App Ideas", "Note taking app, habit tracker, expense manager...", Date().addingTimeInterval(-86400)),
            ("3", "Shopping List", "Milk, eggs, coffee, bread, cheese", Date().addingTimeInterval(-172800))
        ]
    
    var body: some View{
        ScrollView{
            LazyVStack(spacing:2){
                ForEach(self.notes, id: \.id){
                    note in NoteRow(
                        title:note.title,
                        preview:note.preview,
                        date:note.date,
                        isSelected: self.selectedId == note.id
                     ).onTapGesture{
                            self.selectedId = note.id
                    }
                }
            }.padding(8)
        }
        .background(Color(nsColor: .controlBackgroundColor))
    }
}

#Preview {
    NoteListView()
        .frame(width: 280, height: 400)
}




