//
//  LoginResponseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct LoginResponseDTO: Codable {
    let success: Bool
    let message: String
    let token: String
}

