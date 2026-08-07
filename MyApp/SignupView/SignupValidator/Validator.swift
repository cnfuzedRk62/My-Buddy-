//
//  Validator.swift
//  MyApp
//
//  Created by Ravi on 07/08/26.
//

import Foundation

enum Validator {

    static func validateSignup(
        firstName: String,
        lastName: String,
        phone: String,
        email: String,
        password: String
    ) throws {

        guard !firstName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty else {

            throw ValidationError.emptyFirstName
        }

        guard !lastName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty else {

            throw ValidationError.emptyLastName
        }

        let phone = phone.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !phone.isEmpty else {
            throw ValidationError.emptyPhone
        }

        guard phone.count == 10,
              phone.allSatisfy(\.isNumber) else {

            throw ValidationError.invalidPhone
        }

        let email = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !email.isEmpty else {
            throw ValidationError.emptyEmail
        }

        guard isValidEmail(email) else {
            throw ValidationError.invalidEmail
        }

        guard !password.isEmpty else {
            throw ValidationError.emptyPassword
        }

        guard password.count >= 8 else {
            throw ValidationError.invalidPassword
        }
    }

    private static func isValidEmail(_ email: String) -> Bool {

        let regex =
        "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"

        return NSPredicate(format: "SELF MATCHES %@", regex)
            .evaluate(with: email)
    }
}
