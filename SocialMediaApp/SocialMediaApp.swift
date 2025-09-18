//
//  SocialMediaAppApp.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import SwiftUI
import SwiftData

@main
struct SocialMediaApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Post.self,
            User.self,
            Comment.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            HomeRouter().createModule(dbContext: sharedModelContainer.mainContext)
        }
        .modelContainer(sharedModelContainer)
    }
}
