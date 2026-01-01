//
//  EditorView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct EditorView: View{
    
    @ObservedObject var coordinator: AppCoordinator
    
    var body: some View{
        
        VStack(spacing: 0) {
        
            if coordinator.selectedNote != nil {
                textEditor
            } else {
                    emptyState
            }
         }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .textBackgroundColor))
    }
    
    private var textEditor: some View {
            TextEditor(text: self.cotentBinding)
                .font(.body)
                .scrollContentBackground(.hidden)
                .padding()
        }
    
    private var cotentBinding: Binding<String>{
        Binding(
            get:{
                self.coordinator.selectedNote?.content ?? ""
            },
            set:{
                newValue in
                self.coordinator.updateNote(content: newValue)
            }
        )
    }
    
    
    private var emptyState : some View{
        VStack(spacing: 12) {
                    Image(systemName: "doc.text")
                        .font(.system(size: 48))
                        .foregroundStyle(.tertiary)
                    
                    Text("Select a note or create a new one")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview("With Content"){
    
    let coordinator = AppCoordinator.preview
        coordinator.selectedNote = coordinator.notes.first
    return EditorView(coordinator: coordinator)
        .frame(width: 500, height: 400)
    
}

#Preview("Empty State") {
    EditorView(coordinator: .preview)
        .frame(width: 500, height: 400)
        .onAppear {
            // Would need a way to show empty - we'll fix this
        }
}
