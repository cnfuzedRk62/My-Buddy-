//
//  CommonErrorToast.swift
//  MyApp
//
//  Created by Ravi on 07/08/26.
//

import Foundation
import SwiftUI

struct ErrorToastView: View {

    let message: String

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.white)

            Text(message)
                .foregroundStyle(.white)
                .font(.subheadline)

            Spacer()
        }
        .padding()
        .background(Color.red)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(radius: 5)
        .padding(.horizontal)
    }
}

#Preview {
    ErrorToastView(message: "Something went wrong")
}


struct ToastModifier: ViewModifier {

    @Binding var isShowing: Bool

    let message: String

    func body(content: Content) -> some View {

        ZStack(alignment: .top) {

            content

            if isShowing {

                ErrorToastView(message: message)
                    .padding(.top, 50)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .onAppear {

                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {

                            withAnimation {

                                isShowing = false

                            }
                        }
                    }
            }
        }
        .animation(.easeInOut, value: isShowing)
    }
}

extension View {

    func errorToast(
        isShowing: Binding<Bool>,
        message: String
    ) -> some View {

        modifier(
            ToastModifier(
                isShowing: isShowing,
                message: message
            )
        )
    }
}
