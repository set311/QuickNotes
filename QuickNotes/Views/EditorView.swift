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
            if let note = coordinator.selectedNote {
                textEditor(for: note)
            } else {
                        emptyState
                    }
         }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .textBackgroundColor))
    }
    
    private func textEditor(for note: Note) -> some View {
            // For now, just display - editing comes in Phase 3
            ScrollView {
                Text(note.content)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .textSelection(.enabled)
            }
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
