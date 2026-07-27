//
//  ThemeManager.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import Foundation
import SwiftUI
import Combine
final class ThemeManager: ObservableObject {
    @AppStorage("isDarkMode")
    var isDarkMode = false
}
