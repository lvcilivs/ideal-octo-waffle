//
//  AuthenticationViewModel.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 14/11/25.
//

import Foundation

final class AuthenticationViewModel{

    func isValid(identifier: String, password: String) -> Bool {
        let id = identifier.trimmingCharacters(in: .whitespacesAndNewlines)
        if id.isEmpty || password.count < 6 { return false }

        if id.contains("@") {
            return id.contains(".")
        }

        let digits = id.filter { $0.isNumber }
        return digits.count >= 6
    }

    func login(identifier: String, password: String, completion: @escaping (Bool, String) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            if password == "password123" {
                completion(true, "Welcome back!")
            } else {
                completion(false, "Invalid credentials")
            }
        }
    }
}
