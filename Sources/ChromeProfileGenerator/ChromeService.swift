import Foundation
import AppKit

// Service for Chrome profile operations
class ChromeService {
    private let chromePath = "/Applications/Google Chrome.app"
    private let chromeExec = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    
    private var chromeDataPath: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/Application Support/Google/Chrome")
    }
    
    private var localStatePath: URL {
        chromeDataPath.appendingPathComponent("Local State")
    }
    
    func isChromeInstalled() -> Bool {
        FileManager.default.fileExists(atPath: chromePath)
    }
    
    func createProfiles(
        config: ProfileConfig,
        progress: @escaping (Int, Int, String) -> Void
    ) async throws -> [CreatedProfile] {
        guard config.isValid, let destDir = config.directory else {
            throw NSError(domain: "ChromeService", code: 1, userInfo: [NSLocalizedDescriptionKey: "Invalid configuration"])
        }
        
        var results: [CreatedProfile] = []
        let names = config.profileNames()
        
        for (i, name) in names.enumerated() {
            progress(i + 1, names.count, name)
            
            do {
                let profile = try await createSingleProfile(
                    name: name,
                    destDir: destDir,
                    showInManager: config.showInChromeManager,
                    autoOpen: config.autoOpenProfiles && i == 0 // Only auto-open first profile
                )
                results.append(profile)
            } catch {
                results.append(CreatedProfile(
                    name: name,
                    profileDir: "",
                    shortcutPath: nil,
                    success: false,
                    error: error.localizedDescription,
                    isTemporary: !config.showInChromeManager
                ))
            }
            
            // Small delay between profile creations
            try await Task.sleep(nanoseconds: 200_000_000)
        }
        
        return results
    }
    
    private func createSingleProfile(
        name: String,
        destDir: URL,
        showInManager: Bool,
        autoOpen: Bool
    ) async throws -> CreatedProfile {
        let profileDir = "Profile_\(UUID().uuidString.prefix(8))"
        let profilePath = chromeDataPath.appendingPathComponent(profileDir)
        let isTemporary = !showInManager
        
        // Create profile directory
        try FileManager.default.createDirectory(at: profilePath, withIntermediateDirectories: true)
        
        // Create preferences file
        try createPreferences(at: profilePath, name: name, isTemporary: isTemporary)
        
        // Initialize profile with Chrome (brief launch)
        if showInManager {
            try await initializeProfile(profileDir: profileDir)
        }
        
        // Update Local State if showing in manager
        if showInManager {
            try updateLocalState(profileDir: profileDir, name: name)
        }
        
        // Create shortcut app
        let shortcutPath = try createShortcut(
            name: name,
            profileDir: profileDir,
            destDir: destDir,
            isTemporary: isTemporary,
            profilePath: profilePath
        )
        
        // Auto-open if requested
        if autoOpen {
            try await Task.sleep(nanoseconds: 500_000_000)
            NSWorkspace.shared.open(shortcutPath)
        }
        
        return CreatedProfile(
            name: name,
            profileDir: profileDir,
            shortcutPath: shortcutPath,
            success: true,
            error: nil,
            isTemporary: isTemporary
        )
    }
    
    private func createPreferences(at profilePath: URL, name: String, isTemporary: Bool) throws {
        var prefs: [String: Any] = [
            "profile": [
                "name": name,
                "avatar_index": Int.random(in: 0...27),
                "managed_user_id": "",
                "is_ephemeral": isTemporary
            ],
            "browser": [
                "enabled_labs_experiments": []
            ]
        ]
        
        if isTemporary {
            prefs["profile"] = [
                "name": name,
                "avatar_index": Int.random(in: 0...27),
                "is_ephemeral": true,
                "exit_type": "Normal"
            ]
        }
        
        let prefsData = try JSONSerialization.data(withJSONObject: prefs, options: .prettyPrinted)
        try prefsData.write(to: profilePath.appendingPathComponent("Preferences"))
    }
    
    private func initializeProfile(profileDir: String) async throws {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: chromeExec)
        process.arguments = [
            "--profile-directory=\(profileDir)",
            "--no-first-run",
            "--no-default-browser-check",
            "--silent-launch",
            "about:blank"
        ]
        
        try process.run()
        try await Task.sleep(nanoseconds: 1_500_000_000)
        process.terminate()
    }
    
    private func updateLocalState(profileDir: String, name: String) throws {
        guard FileManager.default.fileExists(atPath: localStatePath.path) else { return }
        
        guard let data = try? Data(contentsOf: localStatePath),
              var json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              var profile = json["profile"] as? [String: Any],
              var infoCache = profile["info_cache"] as? [String: Any] else {
            return
        }
        
        // Add new profile to info cache
        infoCache[profileDir] = [
            "name": name,
            "is_ephemeral": false,
            "is_using_default_avatar": true,
            "is_using_default_name": false,
            "avatar_icon": "chrome://theme/IDR_PROFILE_AVATAR_\(Int.random(in: 0...27))"
        ]
        
        profile["info_cache"] = infoCache
        json["profile"] = profile
        
        let updatedData = try JSONSerialization.data(withJSONObject: json, options: .prettyPrinted)
        try updatedData.write(to: localStatePath)
    }
    
    private func createShortcut(
        name: String,
        profileDir: String,
        destDir: URL,
        isTemporary: Bool,
        profilePath: URL
    ) throws -> URL {
        let appPath = destDir.appendingPathComponent("\(name).app")
        let contentsPath = appPath.appendingPathComponent("Contents")
        let macosPath = contentsPath.appendingPathComponent("MacOS")
        let resourcesPath = contentsPath.appendingPathComponent("Resources")
        
        let fm = FileManager.default
        
        // Remove existing
        if fm.fileExists(atPath: appPath.path) {
            try fm.removeItem(at: appPath)
        }
        
        // Create directories
        try fm.createDirectory(at: macosPath, withIntermediateDirectories: true)
        try fm.createDirectory(at: resourcesPath, withIntermediateDirectories: true)
        
        // Create launcher script
        let launcher: String
        if isTemporary {
            // Temporary profile: Include cleanup on exit
            launcher = """
            #!/bin/bash
            PROFILE_DIR="\(profilePath.path)"
            
            # Function to cleanup profile
            cleanup() {
                if [ -d "$PROFILE_DIR" ]; then
                    rm -rf "$PROFILE_DIR"
                fi
            }
            
            # Check if profile exists, if not (shortcut was deleted), exit
            if [ ! -d "$PROFILE_DIR" ]; then
                osascript -e 'display dialog "This profile has been deleted." buttons {"OK"} default button "OK" with icon caution'
                exit 0
            fi
            
            # Launch Chrome with profile
            open -na "Google Chrome" --args --profile-directory="\(profileDir)"
            
            # Note: Profile cleanup happens when app bundle is deleted
            """
        } else {
            // Persistent profile: Simple launcher
            launcher = """
            #!/bin/bash
            open -na "Google Chrome" --args --profile-directory="\(profileDir)"
            """
        }
        
        let launcherPath = macosPath.appendingPathComponent("launcher")
        try launcher.write(to: launcherPath, atomically: true, encoding: .utf8)
        try fm.setAttributes([.posixPermissions: 0o755], ofItemAtPath: launcherPath.path)
        
        // Create cleanup script for temporary profiles
        if isTemporary {
            let cleanupScript = """
            #!/bin/bash
            # This script is called when the app bundle is moved to trash
            PROFILE_DIR="\(profilePath.path)"
            if [ -d "$PROFILE_DIR" ]; then
                rm -rf "$PROFILE_DIR"
            fi
            """
            let cleanupPath = resourcesPath.appendingPathComponent("cleanup.sh")
            try cleanupScript.write(to: cleanupPath, atomically: true, encoding: .utf8)
            try fm.setAttributes([.posixPermissions: 0o755], ofItemAtPath: cleanupPath.path)
        }
        
        // Create Info.plist
        let plist = createInfoPlist(name: name, profileDir: profileDir, isTemporary: isTemporary)
        try plist.write(to: contentsPath.appendingPathComponent("Info.plist"), atomically: true, encoding: .utf8)
        
        // Create PkgInfo
        try "APPL????".write(to: contentsPath.appendingPathComponent("PkgInfo"), atomically: true, encoding: .utf8)
        
        // Create custom icon
        try createCustomIcon(at: resourcesPath, name: name, isTemporary: isTemporary)
        
        return appPath
    }
    
    private func createInfoPlist(name: String, profileDir: String, isTemporary: Bool) -> String {
        let identifier = "com.chromeprofile.\(profileDir.lowercased())"
        let category = isTemporary ? "Temporary Profile" : "Chrome Profile"
        
        return """
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
        <plist version="1.0">
        <dict>
            <key>CFBundleExecutable</key>
            <string>launcher</string>
            <key>CFBundleIconFile</key>
            <string>AppIcon</string>
            <key>CFBundleIconName</key>
            <string>AppIcon</string>
            <key>CFBundleIdentifier</key>
            <string>\(identifier)</string>
            <key>CFBundleName</key>
            <string>\(name)</string>
            <key>CFBundleDisplayName</key>
            <string>\(name)</string>
            <key>CFBundlePackageType</key>
            <string>APPL</string>
            <key>CFBundleShortVersionString</key>
            <string>1.0</string>
            <key>CFBundleVersion</key>
            <string>1</string>
            <key>LSMinimumSystemVersion</key>
            <string>10.13</string>
            <key>NSHighResolutionCapable</key>
            <true/>
            <key>CFBundleGetInfoString</key>
            <string>\(category) - \(name)</string>
            <key>LSApplicationCategoryType</key>
            <string>public.app-category.utilities</string>
        </dict>
        </plist>
        """
    }
    
    private func createCustomIcon(at resourcesPath: URL, name: String, isTemporary: Bool) throws {
        // Try to copy Chrome icon first
        let chromeIconPath = "/Applications/Google Chrome.app/Contents/Resources/app.icns"
        let destIconPath = resourcesPath.appendingPathComponent("AppIcon.icns")
        
        if FileManager.default.fileExists(atPath: chromeIconPath) {
            try FileManager.default.copyItem(atPath: chromeIconPath, toPath: destIconPath.path)
        }
    }
}

// MARK: - Temporary Profile Cleanup Watcher
class ProfileCleanupWatcher {
    static let shared = ProfileCleanupWatcher()
    private var watchedProfiles: [URL: URL] = [:] // shortcutPath: profilePath
    
    func watchProfile(shortcutPath: URL, profilePath: URL) {
        watchedProfiles[shortcutPath] = profilePath
    }
    
    func cleanupDeletedProfiles() {
        for (shortcutPath, profilePath) in watchedProfiles {
            if !FileManager.default.fileExists(atPath: shortcutPath.path) {
                try? FileManager.default.removeItem(at: profilePath)
                watchedProfiles.removeValue(forKey: shortcutPath)
            }
        }
    }
}