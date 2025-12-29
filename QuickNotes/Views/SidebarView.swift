//
//  SidebarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct SidebarView : View {
    
    @State private var selectedFolder:String = "all"
    
    let folders:[(id:String, name:String, icon:String)] = [
        ("all", "All Notes", "tray.full"),
        ("work", "Work", "briefcase"),
        ("personal", "Personal", "person"),
        ("ideas", "Ideas", "lightbulb")
    ]
    
    let tags:[String] = ["urgent", "review", "meeting"]
    
    var body: some View {
        
        List(selection: $selectedFolder){
            Section("Folders"){
                ForEach(self.folders, id: \.id ){
                    folder in Label(folder.name, systemImage: folder.icon).tag(folder.id)
                    }
                }
                Section("Tags"){
                    ForEach(self.tags, id: \.self){
                        tag in Label(tag, systemImage: "tag").tag("tag-\(tag)")
                }
                }
        }.listStyle(.sidebar)
    }
}

#Preview {
    SidebarView().frame(width: 300, height: 400)
}
