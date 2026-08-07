//
//  Service.swift
//  MyApp
//
//  Created by Ravi on 22/07/26.
//

import Foundation

enum error : Error {
    case invalidCredentials
}

protocol LoginProtocol {
    func loginApi(email: String , password : String) async throws -> Bool
}

protocol SignupProtocol {
    func signupAPi(firstName: String, lastName: String, phoneNo: String, email: String , password : String) async throws -> Bool
}



struct Service : LoginProtocol,SignupProtocol {

    func loginApi(email: String, password: String) async throws -> Bool {
        
            try await Task.sleep(nanoseconds: 1000000000)
            if email == "ravi@gmail.com" && password == "123456" {
                return true
            } else {
                throw error.invalidCredentials
            }
          
    }

    func signupAPi(firstName: String, lastName: String, phoneNo: String, email: String, password: String) async throws -> Bool {
          try await Task.sleep(nanoseconds: 100000000)
          return true
    }

}


