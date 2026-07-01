//
//  Swift_Interview_PerpApp.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import SwiftUI

@main
struct Swift_Interview_PerpApp: App {
    @State private var navigationManager = NavigationManager()

    var body: some Scene {
        WindowGroup {
            AppTabView()                          // Bug 3 fix — no NavigationStack here
                .environment(navigationManager)
        }
    }
}
