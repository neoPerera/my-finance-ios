//
//  LoginDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//


struct LoginResponse: Codable {
    let success: Bool
    let message: String
    let token: String
}
