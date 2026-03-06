//
//  LoginResponse.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

struct LoginResponse: Decodable {
    let message: String
    let token: String
    let user: AuthUser
}

struct AuthUser: Decodable {
    let id: Int
    let phone: String?
    let email: String?
    let nombre: String?
}
