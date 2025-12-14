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

private struct ServerErrorMessage: Codable { 
    let message: String 
}

final class APIService: APIServiceProtocol {
    static let shared = APIService()
    private init() {}

    private var baseURL: String {
        return AppConfig.apiBaseURL
    }
    private let keychainService = KeychainService.shared

    // MARK: - Prepare Request (adds Bearer automatically)
    private func prepareRequest(url: URL, method: String, body: Data? = nil) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = method

        if let body = body {
            request.httpBody = body
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        if let token = keychainService.getToken(), !token.isEmpty {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        return request
    }

    // MARK: - POST
    func post<T: Codable, R: Codable>(_ endpoint: String, body: T) async throws -> R {
        let urlString = endpoint.lowercased().hasPrefix("http") ? endpoint : baseURL + endpoint
        guard let url = URL(string: urlString) else { throw APIError.badURL }

        let jsonBody = try JSONEncoder().encode(body)
        let request = prepareRequest(url: url, method: "POST", body: jsonBody)

        return try await send(request)
    }

    // MARK: - GET
    func get<R: Codable>(_ endpoint: String) async throws -> R {
        let urlString = endpoint.lowercased().hasPrefix("http") ? endpoint : baseURL + endpoint
        guard let url = URL(string: urlString) else { throw APIError.badURL }

        let request = prepareRequest(url: url, method: "GET")
        return try await send(request)
    }

    // MARK: - Shared Send Logic
    private func send<R: Codable>(_ request: URLRequest) async throws -> R {
        do {
            guard NetworkMonitor.shared.isConnected else { throw APIError.noInternet }

            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse else { throw APIError.invalidResponse }

            switch httpResponse.statusCode {
            case 200...299:
                do { return try JSONDecoder().decode(R.self, from: data) }
                catch { throw APIError.decodingFailed }

            // Client errors
            case 400: throw APIError.badRequest
            case 401: throw APIError.unauthorized
            case 403: throw APIError.forbidden
            case 404: throw APIError.notFound
            case 409: throw APIError.conflict
            case 429: throw APIError.tooManyRequests

            // Server errors
            case 500: throw APIError.internalServerError
            case 502: throw APIError.badGateway
            case 503: throw APIError.serviceUnavailable
            case 504: throw APIError.gatewayTimeout

            // Other errors
            default:
                if let message = try? JSONDecoder().decode(ServerErrorMessage.self, from: data).message {
                    throw APIError.serverError(message)
                }
                throw APIError.serverError(
                    HTTPURLResponse.localizedString(forStatusCode: httpResponse.statusCode)
                )
            }
        } catch let urlError as URLError {
            switch urlError.code {
            case .timedOut: throw APIError.timeout
            case .cancelled: throw APIError.cancelled
            case .notConnectedToInternet: throw APIError.noInternet
            default: throw APIError.transport(urlError)
            }
        } catch let apiError as APIError {
            throw apiError
        } catch {
            throw APIError.unknown
        }
    }
}

