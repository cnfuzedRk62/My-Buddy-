//
//  LoginView.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import SwiftUI

struct LoginView: View {
    @AppStorage("isLoggedIn")
        private var isLoggedIn = false
    @StateObject private var viewModel = LoginViewModel()
    let welcomeTitle : String = "Welcome Back"
    let subTitle : String = "Please sign in to continue."
    @State var isnavigation: Bool = false
    var body: some View {
        NavigationStack{
            ZStack {
                GradientBackground()
                VStack(spacing: Layout.spacingXL) {
                    Spacer()

                    LogoHeader(title: welcomeTitle, subtitle: subTitle)

                    LoginCard(
                        email: $viewModel.email,
                        password: $viewModel.password,
                        isLoading: viewModel.isLoading,
                        onLogin: { Task {
                           let success = await viewModel.loadApi()
                            if success {
                                isLoggedIn = true
                            }
                        } },
                        onForgotPassword: {}
                    )
                    .padding(.horizontal)

                    Spacer()
                   
                    HStack{
                        Text("Don't have an Account?")
                            .foregroundColor(.primary)
                        Button(action: {
                            isnavigation.toggle()
                        }) {
                            Text("Signup")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                    }.padding()
                        
                    FooterText()
                }
                .padding(.vertical)
                
//                if viewModel.isLoading {
//                    LoaderView()
//                }
            }
            .loginAlerts(
                showSuccess: $viewModel.showSuccessAlert,
                showError: $viewModel.showErrorAlert,
                errorMessage: viewModel.errorMessage
            )
        }
        .fullScreenCover(isPresented: $isnavigation) {
            SignupView()
        }
      
    }
}
