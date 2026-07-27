//
//  RootView.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import Foundation
import SwiftUI

struct RootView: View {

    @AppStorage("isLoggedIn") private var isLoggedIn = false

    var body: some View {

        if isLoggedIn {
            HomeView()
        } else {
            LoginView()
        }
    }
}
