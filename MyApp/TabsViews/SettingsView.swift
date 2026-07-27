//
//  SettingsView.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct SettingsView: View {

    @StateObject private var viewModel = SettingsViewModel()
    @EnvironmentObject var themeManager: ThemeManager
    @State private var showLogoutAlert = false
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    var body: some View {

        NavigationStack {

            List {

                Section("Account") {

                    ForEach(viewModel.accountSettings) { item in
                        SettingsRow(item: item)
                    }
                }

                Section("Preferences") {

                    Toggle("Dark Mode", isOn: $themeManager.isDarkMode)

                    Toggle("Push Notifications",
                           isOn: $viewModel.pushNotification)

                    ForEach(viewModel.preferenceSettings.filter { $0.type == .navigation }) { item in
                        SettingsRow(item: item)
                    }
                }

                Section("Support") {

                    ForEach(viewModel.supportSettings) { item in
                        SettingsRow(item: item)
                    }
                }

                Section {

                    Button(role: .destructive) {
                        showLogoutAlert = true
                    }
                    label: {

                        Label("Logout",
                              systemImage: "rectangle.portrait.and.arrow.right")
                    }.confirmationAlert(
                        isPresented: $showLogoutAlert,
                        title: "Logout",
                        message: "Are you sure you want to logout?"
                    ) {

                        self.isLoggedIn.toggle()

                    } onCancel: {

                        print("Cancelled")
                    }

                    Button(role: .destructive) {

                    } label: {

                        Label("Delete Account",
                              systemImage: "trash")
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}
#Preview("Settings") {
    SettingsView()
}
