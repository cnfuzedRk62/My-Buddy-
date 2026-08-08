//
//  SignupModel.swift
//  MyApp
//
//  Created by Ravi on 23/07/26.
//

import Foundation
import Combine

@MainActor
final class SignupModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var phone: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var message: String = ""
    @Published var showErrorToast = false
    private let service: SignupProtocol
    init(service: SignupProtocol) {
        self.service = service
    }
    
    /// Creates a SignupModel with a default Service on the main actor to avoid actor-isolation warnings.
    static func makeDefault() -> SignupModel {
        SignupModel(service: Service())
    }

    func validatePage() -> Bool {

      do {
            try Validator.validateSignup(firstName: firstName,lastName: lastName,phone: phone,email: email,password: password
         )

        return true

        } catch {

            message = error.localizedDescription
            showErrorToast = true
            return false
        }
    }

    func signup() async -> Bool {
        isLoading = true
        let startTime = Date()

        do {
            let result = try await service.signup(firstName: firstName, lastName: lastName, phone: phone, email: email, password: password)
            
            let elapsed = Date().timeIntervalSince(startTime)
            let remaining = max(0, 0.6 - elapsed)
            if remaining > 0 {
                try? await Task.sleep(for: .seconds(remaining))
            }

            message = "Signup Success"
            showErrorToast = true
            try? await Task.sleep(for: .seconds(1))
            isLoading = false
            return result
        }
        catch {
            let elapsed = Date().timeIntervalSince(startTime)
            let remaining = max(0, 0.6 - elapsed)
            if remaining > 0 {
                try? await Task.sleep(for: .seconds(remaining))
            }
            message = error.localizedDescription
            showErrorToast = true
            isLoading = false
            return false
        }
    }
}

