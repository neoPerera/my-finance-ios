//
//  AppConfig.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

/// Centralized configuration for the app
/// Uses EnvironmentManager for environment-specific settings
public final class AppConfig {
    
    /// The base URL for API requests
    /// Automatically uses the current environment's API base URL
    public static var apiBaseURL: String {
        return EnvironmentManager.shared.apiBaseURL
    }
    
    /// The current environment
    public static var currentEnvironment: Environment {
        return EnvironmentManager.shared.currentEnvironment
    }
    
    /// Check if running in development mode
    public static var isDevelopment: Bool {
        return currentEnvironment == .development
    }
    
    /// Check if running in production mode
    public static var isProduction: Bool {
        return currentEnvironment == .production
    }
    
    /// Analytics key (if needed)
    public static var analyticsKey: String {
        // You can add environment-specific analytics keys here
        switch currentEnvironment {
        case .development:
            return "dev-analytics-key"
        case .production:
            return "prod-analytics-key"
        }
    }
    
    /// Get a configuration value by key (for backward compatibility)
    public static func value(forKey key: String) -> String? {
        // For backward compatibility, you can still read from Secrets.plist if needed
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
}

