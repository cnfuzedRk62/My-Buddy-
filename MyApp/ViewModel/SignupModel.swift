//
//  SignupModel.swift
//  MyApp
//
//  Created by Ravi on 23/07/26.
//

import Foundation
import Combine

class SignupModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var phone: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
   
}
