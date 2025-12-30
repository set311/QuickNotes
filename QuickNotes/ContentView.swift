//
//  ContentView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/28/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        VStack(spacing:0){
            ToolBarView()
            Divider()
            
            HSplitView{
                SidebarView()
                    .frame(minWidth: 150, idealWidth: 200, maxWidth: 250)
                
                NoteListView()
                    .frame(minWidth: 200, idealWidth: 280, maxWidth: 350)
                
                EditorView()
                    .frame(minWidth: 300, idealWidth: 500)
            }
            
            Divider()
            
            StatusBarView(noteCount: 3, statusText: "Saved")
        }
        
    }
}

#Preview {
    ContentView().frame(width: 1000, height: 600)
}
