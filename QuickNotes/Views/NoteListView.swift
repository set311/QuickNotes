//
//  NoteListView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct NoteListView: View{
    
    @ObservedObject var coordinator : AppCoordinator
    
    
    var body: some View{
        
        ScrollView{
            LazyVStack(spacing:2){
            
                ForEach(coordinator.filteredNotes){
                    note in NoteRow(
                        title:note.title,
                        preview:note.preview,
                        date:note.updatedAt,
                        isSelected: coordinator.selectedNote?.id == note.id
                     ).onTapGesture{
                         coordinator.selectNote(note)
                    }
                     .contextMenu{
                         Button(role: .destructive ){
                             self.coordinator.deleteNote(note)
                         }
                     label: {
                         Label("Delete", systemImage:"trash")
                         }
                     }
                }
            }.padding(8)
        }
        .background(Color(nsColor: .controlBackgroundColor))
    }
}

#Preview {
    NoteListView(coordinator: .preview)
        .frame(width: 280, height: 400)
}




