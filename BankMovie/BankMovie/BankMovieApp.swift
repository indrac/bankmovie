//
//  BankMovieApp.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import SwiftUI

@main
struct BankMovieApp: App {
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.viewContext)
        }
    }
}
