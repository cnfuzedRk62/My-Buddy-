//
//  SettingsModel.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import Foundation

struct SettingItem: Identifiable {

    let id = UUID()

    let title: String
    let icon: String
    let type: SettingType
}

enum SettingType {
    case navigation
    case toggle
}
