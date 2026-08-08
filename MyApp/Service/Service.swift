//
//  Service.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import Foundation

enum ServiceError: Error {
    case invalidCredentials
}

protocol LoginProtocol {
    func login(email: String, password: String) async throws -> Bool
}

protocol SignupProtocol {
    func signup(firstName: String, lastName: String, phone: String, email: String, password: String) async throws -> Bool
}

struct Service : LoginProtocol,SignupProtocol {

    func login(email: String, password: String) async throws -> Bool {
        try await Task.sleep(for: .seconds(1))
        if email == "ravi@gmail.com" && password == "123456" {
            return true
        } else {
            throw ServiceError.invalidCredentials
        }
    }

    func signup(firstName: String, lastName: String, phone: String, email: String, password: String) async throws -> Bool {
        try await Task.sleep(for: .milliseconds(100))
        return true
    }
}
