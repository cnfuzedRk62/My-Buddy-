//
//  MyAppApp.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import SwiftUI

@main
struct MyAppApp: App {
    @StateObject private var themeManager = ThemeManager()
    var body: some Scene {
        WindowGroup {
            SplashView().environmentObject(themeManager)
                .preferredColorScheme(
                    themeManager.isDarkMode ? .dark : .light
                )
        }
    }
}
