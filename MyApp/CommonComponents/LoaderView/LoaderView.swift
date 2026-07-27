//
//  LoaderView.swift
//  MyApp
//
//  Created by Ravi on 26/07/26.
//

import SwiftUI

struct LoaderView: View {

    var body: some View {

        ZStack {

            Color.black.opacity(0.35)
                .ignoresSafeArea()

            VStack(spacing: 16) {

                ProgressView()

                Text("Please wait...")
                    .font(.headline)
            }
            .padding(24)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

#Preview {
    LoaderView()
}
