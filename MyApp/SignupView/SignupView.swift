//
//  SignupView.swift
//  MyApp
//
//  Created by Ravi on 23/07/26.
//

import SwiftUI

struct SignupView: View {
    private let welcomeTitle = "Welcome"
    private let subTitle = "Please signup to continue."
    @Environment(\.dismiss) var dismiss
    @StateObject var signupViewModel = SignupModel()
    var body: some View {
        
        ZStack {
            GradientBackground()
            ScrollView{
                VStack(spacing : Layout.spacingXL) {
                    HStack {
                        cancelButton {
                            dismiss()
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    LogoHeader(title: welcomeTitle, subtitle: subTitle)
                    SignupCard(firstName: $signupViewModel.firstName, lastName: $signupViewModel.lastName, phoneNumber: $signupViewModel.phone, email: $signupViewModel.email, password: $signupViewModel.password, isLoading: signupViewModel.isLoading) {
                        if signupViewModel.validatePage(){
                            Task{
                                let success =   await signupViewModel.SignupApi()
                                if success{
                                    self.dismiss()
                                }
                            }

                        }
                    }
                }

            } .scrollDismissesKeyboard(.interactively)
            
        }
        .errorToast(
            isShowing: $signupViewModel.showErrorToast,
            message: signupViewModel.message
        )
    }
}

#Preview {
    SignupView()
}

