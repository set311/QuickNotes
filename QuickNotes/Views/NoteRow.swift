//
//  NoteRow.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import SwiftUI

struct NoteRow:View {
    
    let title:String
    let preview:String
    let date:Date
    let isSelected:Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4){
            Text(title).font(.headline).lineLimit(1)
            
            Text(preview).font(.subheadline).foregroundStyle(.secondary).lineLimit(2)
            
            Text(date, style: .relative).font(.caption).foregroundStyle(.tertiary)
            
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(isSelected ? Color.accentColor.opacity(0.15) : Color.clear)
        .cornerRadius(6)
    }
}


 #Preview("Selected") {
    NoteRow(
        title: "Meeting Notes",
        preview: "Discussed Q1 goals with the team and set priorities for next sprint...",
        date: Date(),
        isSelected: true
    )
    .frame(width: 250)
    .padding()
}

#Preview("Not Selected") {
    NoteRow(
        title: "Shopping List",
        preview: "Milk, eggs, coffee, bread",
        date: Date().addingTimeInterval(-86400),
        isSelected: false
    )
    .frame(width: 250)
    .padding()
}
