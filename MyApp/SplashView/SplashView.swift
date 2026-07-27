//
//  SplashView.swift
//  MyApp
//
//  Created by Ravi on 27/07/26.
//

import SwiftUI

struct SplashView: View {

    @State private var showHome = false

    var body: some View {

        if showHome {

            RootView()

        } else {

            ZStack {

                LinearGradient(
                    colors: [.blue, .purple],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {

                    Image("splash")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                }
            }
            .task {

                try? await Task.sleep(for: .seconds(2))

                withAnimation(.easeInOut) {
                    showHome = true
                }
            }
        }
    }
}

#Preview("Splash") {
    SplashView()
}
