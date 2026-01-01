//
//  ContentView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/28/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var coordinator = AppCoordinator.preview

    var body: some View {
        
        VStack(spacing:0){
            
            ToolBarView(coordinator: self.coordinator)
            Divider()
            
            HSplitView{
                SidebarView(coordinator: self.coordinator)
                    .frame(minWidth: 150, idealWidth: 200, maxWidth: 250)
                
                NoteListView(coordinator: self.coordinator)
                    .frame(minWidth: 200, idealWidth: 280, maxWidth: 350)
                
                EditorView(coordinator: self.coordinator)
                    .frame(minWidth: 300, idealWidth: 500)
            }
            
            Divider()
            
                StatusBarView(coordinator: self.coordinator)
        }
        
    }
}

#Preview {
    ContentView().frame(width: 1000, height: 600)
}
