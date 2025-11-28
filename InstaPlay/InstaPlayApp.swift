//
//  InstaPlayApp.swift
//  InstaPlay
//
//  Created by Adham Raouf on 28/11/2025.
//

import SwiftUI

@main
struct InstaPlayApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabBarRepresentable()
                .ignoresSafeArea(.all)
        }
    }
}
