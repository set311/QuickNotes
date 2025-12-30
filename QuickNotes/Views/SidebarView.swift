//
//  SidebarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct SidebarView : View {
    
    @ObservedObject var coordinator: AppCoordinator

    var body: some View {
        
        List{
              Section("Folders"){
                
                SidebarRow(
                    name: "All Notes",
                    icon: "tray.full",
                    isSelected: coordinator.selectedFolder == nil
                )
                .onTapGesture {
                    coordinator.selectFolder(nil)
                              }
                
                // Actual folders
                ForEach(coordinator.folders) {
                    folder in SidebarRow(
                    name: folder.name,
                    icon: folder.icon,
                    isSelected: coordinator.selectedFolder?.id == folder.id
                    ).onTapGesture {
                        coordinator.selectFolder(folder)}
                    }
                }
        }.listStyle(.sidebar)
    }
}

struct SidebarRow: View {
    let name: String
    let icon: String
    let isSelected: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: 20)
            Text(name)
            Spacer()
        }
        .padding(.vertical, 4)
        .padding(.horizontal, 8)
        .background(isSelected ? Color.accentColor.opacity(0.2) : Color.clear)
        .cornerRadius(6)
    }
}

#Preview {
    SidebarView(coordinator: .preview)
        .frame(width: 300, height: 400)
}
