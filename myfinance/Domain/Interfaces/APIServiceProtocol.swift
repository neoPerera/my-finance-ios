//
//  APIService.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//

import Foundation

protocol APIServiceProtocol {
    func post<T: Codable, R: Codable>(_ endpoint: String, body: T) async throws -> R
    func get<R: Codable>(_ endpoint: String) async throws -> R
}
