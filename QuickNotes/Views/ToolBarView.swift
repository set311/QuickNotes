//
//  ToolBarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct ToolBarView: View {
    
    @State private var searchText: String = ""
    
    var body: some View {
        HStack(spacing: 12) {
           
            //Search field
            HStack{
                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(.secondary)
                                
                TextField("Search notes...", text: $searchText)
                                    .textFieldStyle(.plain)
                                
                if !searchText.isEmpty {
                    Button(action: { searchText = "" }) {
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
        .padding(.horizontal)
        .padding(.vertical, 8)
        
        Spacer()
        
        // Action buttons
        Button(action: { print("New note tapped") }) {
            Image(systemName: "plus")
        }
        .keyboardShortcut("n", modifiers: .command)
                    
        Button(action: { print("Settings tapped") }) {
            Image(systemName: "gearshape")
        }

    }
}

#Preview {
    ToolBarView()
        .frame(width: 400, height: 30)
}
