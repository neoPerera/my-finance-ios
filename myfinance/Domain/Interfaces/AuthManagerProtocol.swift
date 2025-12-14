//
//  AuthServiceProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//


import Foundation

protocol AuthServiceProtocol {
    var isLoggedIn: Bool { get }
    func login(username: String, password: String) async throws
    func logout()
    func validateUser() async
}
