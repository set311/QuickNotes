//
//  AppCoordinator+Preview.swift
//  QuickNotes
//
//  Created by Jesus Cagide on 12/29/25.
//

import Foundation
import SwiftUI



extension AppCoordinator {
    
    static var preview: AppCoordinator {
        let coordinator = AppCoordinator()
        
        // Sample folders
        let workFolder = Folder(name: "Work", icon: "briefcase")
        let personalFolder = Folder(name: "Personal", icon: "person")
        let ideasFolder = Folder(name: "Ideas", icon: "lightbulb")
        
        coordinator.folders = [workFolder, personalFolder, ideasFolder]
        
        // Sample notes
        let note1 = Note(
            title: "Meeting Notes",
            content: "# Meeting Notes\n\nDiscussed project timeline and deliverables.",
            folderId: workFolder.id
        )
        
        let note2 = Note(
            title: "Ideas",
            content: "# Ideas\n\nNew app features to consider.",
            folderId: ideasFolder.id
        )
        
        let note3 = Note(
            title: "Shopping List",
            content: "# Shopping\n\nMilk, eggs, bread.",
            folderId: personalFolder.id
        )
        
        coordinator.notes = [note1, note2, note3]
        
        return coordinator
    }
}
