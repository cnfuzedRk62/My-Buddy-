//
//  SignupValidator.swift
//  MyApp
//
//  Created by Ravi on 07/08/26.
//

import Foundation

enum ValidationError: LocalizedError {

    case emptyFirstName
    case emptyLastName
    case emptyPhone
    case invalidPhone
    case emptyEmail
    case invalidEmail
    case emptyPassword
    case invalidPassword

    var errorDescription: String? {

        switch self {

        case .emptyFirstName:
            return "Please enter your first name."

        case .emptyLastName:
            return "Please enter your last name."

        case .emptyPhone:
            return "Please enter your phone number."

        case .invalidPhone:
            return "Please enter a valid 10-digit phone number."

        case .emptyEmail:
            return "Please enter your email."

        case .invalidEmail:
            return "Please enter a valid email address."

        case .emptyPassword:
            return "Please enter your password."

        case .invalidPassword:
            return "Password must contain at least 8 characters."
        }
    }
}
