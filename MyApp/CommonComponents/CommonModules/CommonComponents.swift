//
//  CommonComponents.swift
//  MyApp
//
//  Created by Ravi on 23/07/26.
//

import Foundation
import SwiftUI


// MARK: - Subviews
 struct GradientBackground: View {
    var body: some View {
        LinearGradient(
            colors: [.blue.opacity(0.8), .purple.opacity(0.8)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

struct cancelButton : View {
    let action: () -> Void
    var body: some View {
        Button {
            action()
        } label: {
            Image(systemName: "xmark")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(10)
                .background(.white.opacity(0.2))
                .clipShape(Circle())
        }
        Spacer()
    }
}

 struct LogoHeader: View {
      var title : String
      var subtitle : String
    var body: some View {
        VStack(spacing: Layout.spacingS) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 90))
                .foregroundStyle(.white)
                .accessibilityHidden(true)

            VStack(spacing: 8) {
                Text(title)
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text(subtitle)
                    .foregroundColor(.white.opacity(0.85))
            }
            .multilineTextAlignment(.center)
        }
    }
}

struct LoginCard: View {
    @Binding var email: String
    @Binding var password: String
    var isLoading: Bool
    var onLogin: () -> Void
    var onForgotPassword: () -> Void

    var body: some View {
        CardContainer {
            VStack(spacing: Layout.spacingL) {
                InputRow(
                    systemImage: "envelope.fill",
                    placeholder: "Email",
                    text: $email
                )
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .accessibilityLabel("Email")

                SecureInputRow(
                    systemImage: "lock.fill",
                    placeholder: "Password",
                    text: $password
                )
                .accessibilityLabel("Password")

                PrimaryButton(
                    title: isLoading ? "" : "Login",
                    isLoading: isLoading,
                    action: onLogin
                )
                .disabled(isLoading)

                Button("Forgot Password?", action: onForgotPassword)
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    .buttonStyle(.plain)
                    .accessibilityHint("Reset your password")
            }
        }
        .padding(15)
    }
}

struct SignupCard: View {
    @Binding var firstName: String
    @Binding var lastName: String
    @Binding var phoneNumber: String
    @Binding var email: String
    @Binding var password: String
    var isLoading: Bool
    var onSignup: () -> Void
    var body: some View {
        CardContainer {
            VStack(spacing: Layout.spacingL) {
                
                InputRow(
                    systemImage: "person.circle.fill",
                    placeholder: "First Name",
                    text: $firstName
                )
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                
                InputRow(
                    systemImage: "person.circle.fill",
                    placeholder: "Last Name",
                    text: $lastName
                )
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                
                InputRow(
                    systemImage: "phone.fill",
                    placeholder: "Mobile No",
                    text: $phoneNumber
                ).keyboardType(.numberPad)
                    .onChange(of: phoneNumber) { _, newValue in

                        // Keep only numbers
                        let numbersOnly = newValue.filter(\.isNumber)

                        // Limit to 10 digits
                        phoneNumber = String(numbersOnly.prefix(10))
                    }
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.numberPad)
                .textContentType(.telephoneNumber)
                .accessibilityLabel("Mobile")
                
                
                InputRow(
                    systemImage: "envelope.fill",
                    placeholder: "Email",
                    text: $email
                )
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .accessibilityLabel("Email")

                SecureInputRow(
                    systemImage: "lock.fill",
                    placeholder: "Password",
                    text: $password
                )
                .accessibilityLabel("Password")

                PrimaryButton(
                    title: isLoading ? "" : "Signup",
                    isLoading: isLoading,
                    action: onSignup
                )
                .disabled(isLoading)
            }
        }
        .padding(25)
    }
}


struct CardContainer<Content: View>: View {
    @ViewBuilder var content: () -> Content
    var body: some View {
        content()
            .padding(25)
            .background(.white)
            .cornerRadius(25)
            .shadow(radius: 20)
    }
}

 struct InputRow: View {
    let systemImage: String
    let placeholder: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: Layout.spacingM) {
            Image(systemName: systemImage)
                .foregroundColor(.gray)
            TextField(placeholder, text: $text)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}

 struct SecureInputRow: View {
    let systemImage: String
    let placeholder: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: Layout.spacingM) {
            Image(systemName: systemImage)
                .foregroundColor(.gray)
            SecureField(placeholder, text: $text)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}

 struct PrimaryButton: View {
    let title: String
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text(title)
                        .font(.headline)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                LinearGradient(
                    colors: [.blue, .purple],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundColor(.white)
            .cornerRadius(15)
            .shadow(color: .blue.opacity(0.4), radius: 8, y: 5)
        }
    }
}

 struct FooterText: View {
    var body: some View {
        Text("© 2026 MyApp")
            .foregroundColor(.white.opacity(0.8))
            .font(.footnote)
            .accessibilityLabel("Copyright 2026 MyApp")
    }
}

// MARK: - Modifiers
 struct LoginAlerts: ViewModifier {
    @Binding var showSuccess: Bool
    @Binding var showError: Bool
    var errorMessage: String

    func body(content: Content) -> some View {
        content
            .alert("Login Successful 🎉", isPresented: $showSuccess) {
                Button("OK") {}
            } message: {
                Text("Welcome back!")
            }
            .alert("Login Failed", isPresented: $showError) {
                Button("OK") {}
            } message: {
                Text(errorMessage)
            }
    }
}

 extension View {
    func loginAlerts(showSuccess: Binding<Bool>, showError: Binding<Bool>, errorMessage: String) -> some View {
        modifier(LoginAlerts(showSuccess: showSuccess, showError: showError, errorMessage: errorMessage))
    }
     
     func confirmationAlert(
         isPresented: Binding<Bool>,
         title: String,
         message: String,
         confirmTitle: String = "Yes",
         cancelTitle: String = "Cancel",
         onConfirm: @escaping () -> Void,
         onCancel: @escaping () -> Void = {}
     ) -> some View {

         modifier(
             ConfirmationAlertModifier(
                 isPresented: isPresented,
                 title: title,
                 message: message,
                 confirmTitle: confirmTitle,
                 cancelTitle: cancelTitle,
                 onConfirm: onConfirm,
                 onCancel: onCancel
             )
         )
     }
}

// MARK: - Layout Constants
 enum Layout {
    static let spacingS: CGFloat = 8
    static let spacingM: CGFloat = 12
    static let spacingL: CGFloat = 20
    static let spacingXL: CGFloat = 30
}

struct CommonCardView : View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 0)
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        }.padding(40)
    }
}

// AlertView for Yes or Cancel
struct ConfirmationAlertModifier: ViewModifier {
    @Binding var isPresented: Bool
    let title: String
    let message: String
    let confirmTitle: String
    let cancelTitle: String
    let onConfirm: () -> Void
    let onCancel: () -> Void

    func body(content: Content) -> some View {

        content.alert(title, isPresented: $isPresented) {

            Button(cancelTitle, role: .cancel) {
                onCancel()
            }

            Button(confirmTitle, role: .destructive) {
                onConfirm()
            }

        } message: {

            Text(message)
        }
    }
}



  


