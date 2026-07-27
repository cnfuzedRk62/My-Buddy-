//
//  LoginViewModel.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import Foundation
import Combine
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
    
    func loadApi() async -> Bool{
        guard !email.isEmpty, !password.isEmpty else {
            return false
        }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            isLoading = true
            try await Task.sleep(nanoseconds: 10000)
            let reslut = try await service.loginApi(email: email, password: password)
            if reslut {
                showSuccessAlert = true
                return true
              }
        }catch let error as error {
            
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
