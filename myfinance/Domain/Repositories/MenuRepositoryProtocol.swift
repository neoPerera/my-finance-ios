//
//  MenuRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol MenuRepositoryProtocol {
    func fetchMenuItems() async throws -> [MenuItem]
}

