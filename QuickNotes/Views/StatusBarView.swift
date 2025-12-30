//
//  StatusBarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct StatusBarView: View {
    let noteCount : Int
    let statusText:String
    
    var body: some View {
        
        HStack{
            
            Text("📝 \(noteCount) notes").font(.caption).foregroundStyle(.secondary)
            
            Spacer()
            
            Text(statusText).font(.caption).foregroundStyle(.secondary)
            
        }.padding(.horizontal)
         .padding(.vertical, 6)
         .background(Color(nsColor: .windowBackgroundColor))
    }
}

#Preview {
    VStack(spacing:20){
        StatusBarView(noteCount: 3, statusText: "Saved")
        StatusBarView(noteCount: 12, statusText: "Saving ..")
        StatusBarView(noteCount: 0, statusText: "")

    }.frame(width:400)
    
}


