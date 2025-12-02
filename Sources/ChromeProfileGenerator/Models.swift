import Foundation
import SwiftUI

// MARK: - Profile Configuration
struct ProfileConfig {
    var name: String
    var count: Int
    var directory: URL?
    var showInChromeManager: Bool
    var autoOpenProfiles: Bool
    
    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && 
        count > 0 && 
        directory != nil
    }
    
    func profileNames() -> [String] {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        if count == 1 { return [trimmed] }
        return (1...count).map { "\(trimmed) - \($0)" }
    }
}

// MARK: - Created Profile Result
struct CreatedProfile: Identifiable {
    let id = UUID()
    let name: String
    let profileDir: String
    let shortcutPath: URL?
    let success: Bool
    let error: String?
    let isTemporary: Bool
}

// MARK: - Profile Type
enum ProfileType: String, CaseIterable {
    case persistent = "Persistent"
    case temporary = "Temporary"
    
    var description: String {
        switch self {
        case .persistent:
            return "Profiles will be visible in Chrome's profile manager and persist after shortcut deletion"
        case .temporary:
            return "Profiles are hidden from Chrome and will be deleted when shortcut is removed"
        }
    }
    
    var icon: String {
        switch self {
        case .persistent: return "externaldrive.fill"
        case .temporary: return "clock.arrow.circlepath"
        }
    }
}

// MARK: - App Theme
struct AppTheme {
    static let primaryGradient: [Color] = [
        Color(red: 0.2, green: 0.5, blue: 1.0),
        Color(red: 0.5, green: 0.3, blue: 1.0)
    ]
    
    static let successGradient: [Color] = [
        Color(red: 0.2, green: 0.8, blue: 0.4),
        Color(red: 0.1, green: 0.6, blue: 0.5)
    ]
    
    static let cardBackground = Color.white.opacity(0.05)
    static let cardBorder = Color.white.opacity(0.1)
    static let inputBackground = Color.white.opacity(0.08)
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.6)
    static let textMuted = Color.white.opacity(0.4)
}