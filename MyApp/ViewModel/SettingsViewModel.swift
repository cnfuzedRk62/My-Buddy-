//
//  SettingsViewModel.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import Foundation
import Combine

class SettingsViewModel: ObservableObject {
    
    @Published var darkMode = false
    @Published var pushNotification = true

       let accountSettings: [SettingItem] = [
           SettingItem(title: "Edit Profile", icon: "person.crop.circle", type: .navigation),
           SettingItem(title: "Change Password", icon: "lock", type: .navigation),
           SettingItem(title: "Privacy", icon: "hand.raised", type: .navigation),
           SettingItem(title: "Notifications", icon: "bell", type: .navigation)
       ]

       let preferenceSettings: [SettingItem] = [
           SettingItem(title: "Dark Mode", icon: "moon.fill", type: .toggle),
           SettingItem(title: "Push Notifications", icon: "app.badge", type: .toggle),
           SettingItem(title: "Language", icon: "globe", type: .navigation),
           SettingItem(title: "Appearance", icon: "paintbrush", type: .navigation)
       ]

       let supportSettings: [SettingItem] = [
           SettingItem(title: "Help Center", icon: "questionmark.circle", type: .navigation),
           SettingItem(title: "Terms & Conditions", icon: "doc.text", type: .navigation),
           SettingItem(title: "Privacy Policy", icon: "lock.doc", type: .navigation),
           SettingItem(title: "Rate App", icon: "star", type: .navigation),
           SettingItem(title: "Contact Us", icon: "envelope", type: .navigation)
       ]
    
}
