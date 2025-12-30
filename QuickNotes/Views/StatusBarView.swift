//
//  StatusBarView.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct StatusBarView: View {
    
    @ObservedObject var coordinator: AppCoordinator

    
    var body: some View {
        
        HStack{
            
            Text("📝 \(self.coordinator.filteredNotes.count) notes")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Spacer()
            
            Text("")
                .font(.caption)
                .foregroundStyle(.secondary)
            
        }.padding(.horizontal)
         .padding(.vertical, 6)
         .background(Color(nsColor: .windowBackgroundColor))
    }
}

#Preview {
    StatusBarView(coordinator: .preview)
           .frame(width: 400)
}


