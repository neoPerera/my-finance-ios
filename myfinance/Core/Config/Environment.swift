//
//  Environment.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//
//  Environment Configuration
//  ==========================
//  This file manages environment selection and API base URLs.
//  All values are read from Secrets.plist - no hardcoded values.
//
//  Required Secrets.plist keys:
//  - apiBaseURL: Test/Development API base URL (e.g., "http://localhost:8081/")
//  - apiBaseURLProd: Production API base URL (e.g., "https://api-myfinance.chanuthperera.com/")
//  - env (optional): "test" or "prod" to override default selection
//
//  Environment Selection Priority:
//  1. Secrets.plist "environmentSelection" key (manual override)
//  2. UserDefaults (if manually changed in app)
//  3. Build configuration (Debug = Development, Release = Production)
//  4. Environment variable APP_ENVIRONMENT (for CI/CD)
//

import Foundation

/// Typealias to avoid conflict with SwiftUI's Environment
public typealias AppEnvironment = Environment

/// Represents the different environments the app can run in
public enum Environment: String, CaseIterable {
    case development = "Development"
    case production = "Production"
    
    /// Initialize from Secrets.plist "env" value
    /// Supports: "test", "Test", "development", "Development" -> Development
    /// Supports: "prod", "Prod", "production", "Production" -> Production
    init?(fromEnvString envString: String) {
        let lowercased = envString.lowercased()
        switch lowercased {
        case "test", "testing", "development", "dev":
            self = .development
        case "prod", "production":
            self = .production
        default:
            // Try raw value match
            if let env = Environment(rawValue: envString) {
                self = env
            } else {
                return nil
            }
        }
    }
    
    /// The base URL for API requests in this environment
    /// Reads from Secrets.plist - no hardcoded values
    public var apiBaseURL: String {
        let plistKey: String
        switch self {
        case .development:
            plistKey = "apiBaseURL" // Test/Dev URL from Secrets.plist
        case .production:
            plistKey = "apiBaseURLProd" // Production URL from Secrets.plist
        }
        
        guard let url = Self.readFromPlist(key: plistKey) else {
            assertionFailure("Missing '\(plistKey)' in Secrets.plist")
            return "" // Return empty string if not found
        }
        
        return url
    }
    
    /// Read a value from Secrets.plist
    static func readFromPlist(key: String) -> String? {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist") else {
            return nil
        }
        guard let data = try? Data(contentsOf: url) else {
            return nil
        }
        guard let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any] else {
            return nil
        }
        return plist[key] as? String
    }
    
    /// Display name for the environment
    public var displayName: String {
        return rawValue
    }
}

/// Manages the current app environment and configuration
public final class EnvironmentManager {
    public static let shared = EnvironmentManager()
    
    /// The current environment
    public private(set) var currentEnvironment: Environment
    
    private init() {
        // Priority: Secrets.plist > UserDefaults > Build Configuration
        
        // First, check Secrets.plist for environment selection (key: "env")
        if let envString = Self.readFromPlist(key: "env"),
           let env = Environment(fromEnvString: envString) {
            self.currentEnvironment = env
            return
        }
        
        // Check if user has manually selected an environment (for testing)
        if let savedEnvironment = UserDefaults.standard.string(forKey: "selectedEnvironment"),
           let env = Environment(rawValue: savedEnvironment) {
            self.currentEnvironment = env
            return
        }
        
        // Check build configuration
        #if DEBUG
        // In Debug builds, default to Development
        self.currentEnvironment = .development
        #else
        // In Release builds, default to Production
        self.currentEnvironment = .production
        #endif
        
        // Override with environment variable if set (useful for CI/CD)
        if let envString = ProcessInfo.processInfo.environment["APP_ENVIRONMENT"],
           let env = Environment(rawValue: envString) {
            self.currentEnvironment = env
        }
    }
    
    /// Read a value from Secrets.plist
    private static func readFromPlist(key: String) -> String? {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist") else {
            return nil
        }
        guard let data = try? Data(contentsOf: url) else {
            return nil
        }
        guard let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any] else {
            return nil
        }
        return plist[key] as? String
    }
    
    /// The current API base URL
    public var apiBaseURL: String {
        return currentEnvironment.apiBaseURL
    }
    
    /// Change the current environment (useful for testing or manual switching)
    public func setEnvironment(_ environment: Environment) {
        currentEnvironment = environment
        UserDefaults.standard.set(environment.rawValue, forKey: "selectedEnvironment")
        UserDefaults.standard.synchronize()
        
        // Post notification for any listeners
        NotificationCenter.default.post(
            name: .environmentDidChange,
            object: nil,
            userInfo: ["environment": environment as AppEnvironment]
        )
    }
    
    /// Reset to default environment based on Secrets.plist or build configuration
    public func resetToDefault() {
        UserDefaults.standard.removeObject(forKey: "selectedEnvironment")
        UserDefaults.standard.synchronize()
        
        // Try to read from Secrets.plist first
        if let envString = Self.readFromPlist(key: "env"),
           let env = Environment(fromEnvString: envString) {
            currentEnvironment = env
        } else {
            // Fallback to build configuration
            #if DEBUG
            currentEnvironment = .development
            #else
            currentEnvironment = .production
            #endif
        }
        
        NotificationCenter.default.post(
            name: .environmentDidChange,
            object: nil,
            userInfo: ["environment": currentEnvironment as AppEnvironment]
        )
    }
}

extension Notification.Name {
    static let environmentDidChange = Notification.Name("environmentDidChange")
}

