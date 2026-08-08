//
//  LoginViewModel.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import Foundation
import Combine

@MainActor
class LoginViewModel: ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var error: String?
    @Published var showSuccessAlert = false
    @Published var showErrorAlert = false
    @Published var errorMessage = ""
    
    private let service : LoginProtocol
    init(service: LoginProtocol = Service()) {
        self.service = service
    }
    
    func login() async -> Bool{
        guard !email.isEmpty, !password.isEmpty else {
            return false
        }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await Task.sleep(for: .milliseconds(10))
            let reslut = try await service.login(email: email, password: password)
            if reslut {
                showSuccessAlert = true
                return true
              }
        }catch let error as ServiceError {
            
            switch error {
            case .invalidCredentials:
                errorMessage = "Invalid email or password."
            }

            showErrorAlert = true

        } catch {

            errorMessage = error.localizedDescription
            showErrorAlert = true
        }
        return false
    }
    
}
