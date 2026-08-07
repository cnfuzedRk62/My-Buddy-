//
//  SignupModel.swift
//  MyApp
//
//  Created by Ravi on 23/07/26.
//

import Foundation
import Combine

final class SignupModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var phone: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var message : String = ""
    @Published var showErrorToast = false
    private let service : SignupProtocol
    init(service : SignupProtocol = Service()) {
        self.service = service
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

    func SignupApi() async -> Bool{

           isLoading = true
            let startTime = Date()
            defer {
                isLoading = false
            }

        do{

            let result = try await service.signupAPi(firstName: firstName, lastName: lastName, phoneNo: phone, email: email, password: password)
            // Ensure loader is visible for at least 2 seconds
            let elapsed = Date().timeIntervalSince(startTime)
            let remaining = max(0, 2.0 - elapsed)

            if remaining > 0 {
                try await Task.sleep(for: .seconds(remaining))
            }

             showErrorToast = true
             message = "Signup Success"
             try await Task.sleep(for: .seconds(1))
             return result
        }
        catch {
            showErrorToast = true
            message = "Something went Wrong"
            return false

      }
    }
}
