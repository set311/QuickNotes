//
//  SaveStatus.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/28/25.
//

import Foundation

enum SaveStatus:Equatable{
    case idle
    case saving
    case saved
    case error(String)
    
    var displayText:String{
        switch self{
        case .idle:return ""
        case .saving:return "Saving..."
        case .saved:return "Saved"
        case .error(let message):return "⚠ \(message)"
        }
    }
}
