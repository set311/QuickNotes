//
//  EditorView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct EditorView: View{
    
    @State var content: String = """
    # Q1 Planning Meeting
    
    Discussed roadmap priorities with the team.
    
    ## Action Items
    - Finalize feature specs
    - Schedule design review
    - Update project timeline
    """
    
    var body: some View{
        VStack(spacing:0){
            if content.isEmpty{
                self.emptyState
            }else{
                self.textEditor
            }
        }
    }
    
    private var textEditor: some View{
        TextEditor(text: $content)
            .font(.body)
            .scrollContentBackground(.hidden)
            .padding()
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

#Preview("With Content") {
    EditorView()
        .frame(width: 500, height: 400)
}

#Preview("Empty State") {
    EditorView(content: "")
        .frame(width: 500, height: 400)
        .onAppear {
            // Would need a way to show empty - we'll fix this
        }
}
