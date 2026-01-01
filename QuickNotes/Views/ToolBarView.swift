//
//  ToolBarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct ToolBarView: View {
    
    
    @ObservedObject var coordinator : AppCoordinator
    
    
    
    var body: some View {
        HStack(spacing: 0) {
           
            //Search field
            searchField

            Spacer()
            // Action buttons
            Button(action: {
                    self.coordinator.createNote() }) {
                    Image(systemName: "plus")
            }
            .keyboardShortcut("n", modifiers: .command)
                        
            
            Button(action: { print("Settings tapped") }) {
                Image(systemName: "gearshape")
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
                
    }
    
    private var searchField: some View {
    
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                
                TextField("Search notes...", text: $coordinator.searchQuery)
                    .textFieldStyle(.plain)
                
                if !coordinator.searchQuery.isEmpty {
                    Button(action: {
                        coordinator.clearSearch()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(8)
            .background(Color(nsColor: .controlBackgroundColor))
            .cornerRadius(8)
            .frame(maxWidth: 300)
        }
}

#Preview {
    ToolBarView(coordinator: .preview)
        .frame(width: 400, height: 100)
}
