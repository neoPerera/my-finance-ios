//
//  AppConfig.swift
//  
//
//  Created by OpenAI on 2025-12-06.
//

import Foundation

/// A centralized configuration struct for accessing secret keys stored in `Secrets.plist`.
///
/// To add keys, create or update the `Secrets.plist` file in the main bundle with key-value pairs.
/// Do NOT commit `Secrets.plist` containing real secrets to version control for production builds.
/// Instead, use environment-specific or secure storage mechanisms for production secrets.
///
/// Example `Secrets.plist` keys:
/// - apiBaseURL (String)
/// - analyticsKey (String)
///
/// Usage:
/// ```
/// let baseURL = AppConfig.apiBaseURL
/// let analyticsKey = AppConfig.analyticsKey
/// let anyValue = AppConfig.value(forKey: "someKey")
/// ```
public final class AppConfig {
    
    /// The underlying dictionary loaded from `Secrets.plist`.
    private static let secrets: [String: Any] = {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist") else {
            assertionFailure("Secrets.plist not found in main bundle.")
            return [:]
        }
        guard let data = try? Data(contentsOf: url) else {
            assertionFailure("Unable to load data from Secrets.plist")
            return [:]
        }
        do {
            let plist = try PropertyListSerialization.propertyList(from: data, options: [], format: nil)
            if let dict = plist as? [String: Any] {
                return dict
            } else {
                assertionFailure("Secrets.plist is not a dictionary.")
                return [:]
            }
        } catch {
            assertionFailure("Error parsing Secrets.plist: \(error)")
            return [:]
        }
    }()
    
    /// The base URL string for API requests.
    public static var apiBaseURL: String {
        return value(forKey: "apiBaseURL") ?? "https://api.example.com"
    }
    
    /// The analytics key string.
    public static var analyticsKey: String {
        return value(forKey: "analyticsKey") ?? ""
    }
    
    /// Returns the value for the given key casted to the expected type.
    /// - Parameter key: The key to look up in `Secrets.plist`.
    /// - Returns: The value casted to `T` if available, otherwise nil.
    public static func value<T>(forKey key: String) -> T? {
        guard let value = secrets[key] as? T else {
            assertionFailure("Missing or invalid type for key '\(key)' in Secrets.plist")
            return nil
        }
        return value
    }
    
    private init() {}
}
