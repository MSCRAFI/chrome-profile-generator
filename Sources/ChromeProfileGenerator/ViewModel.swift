import SwiftUI
import AppKit

// Main view model handling app state and logic
@MainActor
class ViewModel: ObservableObject {
    // MARK: - Input Fields
    @Published var profileName = ""
    @Published var profileCount = "1"
    @Published var selectedDir: URL?
    @Published var dirPath = ""
    
    // MARK: - Options
    @Published var showInChromeManager = true
    @Published var autoOpenProfiles = false
    
    // MARK: - State
    @Published var isCreating = false
    @Published var progress = 0
    @Published var total = 0
    @Published var currentName = ""
    
    // MARK: - Alerts & Results
    @Published var showAlert = false
    @Published var alertTitle = ""
    @Published var alertMessage = ""
    @Published var alertType: AlertType = .info
    
    @Published var results: [CreatedProfile] = []
    @Published var showResults = false
    
    // MARK: - Services
    private let service = ChromeService()
    
    enum AlertType {
        case success, error, info
        
        var color: Color {
            switch self {
            case .success: return .green
            case .error: return .red
            case .info: return .blue
            }
        }
    }
    
    // MARK: - Computed Properties
    var isValid: Bool {
        !profileName.trimmingCharacters(in: .whitespaces).isEmpty &&
        countInt > 0 &&
        countInt <= 100 &&
        selectedDir != nil
    }
    
    var countInt: Int { 
        max(1, min(100, Int(profileCount) ?? 1))
    }
    
    var progressPercent: Double {
        guard total > 0 else { return 0 }
        return Double(progress) / Double(total)
    }
    
    var profileType: ProfileType {
        showInChromeManager ? .persistent : .temporary
    }
    
    // MARK: - Actions
    func selectDirectory() {
        let panel = NSOpenPanel()
        panel.title = "Select Destination Folder"
        panel.message = "Choose where to save Chrome profile shortcuts"
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.canCreateDirectories = true
        panel.allowsMultipleSelection = false
        panel.prompt = "Select"
        
        if panel.runModal() == .OK {
            selectedDir = panel.url
            dirPath = panel.url?.path ?? ""
        }
    }
    
    func create() {
        guard isValid else {
            showError("Invalid Input", "Please fill in all required fields correctly.")
            return
        }
        
        guard service.isChromeInstalled() else {
            showError("Chrome Not Found", "Google Chrome is not installed on this Mac. Please install Chrome first.")
            return
        }
        
        isCreating = true
        total = countInt
        progress = 0
        results = []
        showResults = false
        
        Task {
            do {
                let config = ProfileConfig(
                    name: profileName,
                    count: countInt,
                    directory: selectedDir,
                    showInChromeManager: showInChromeManager,
                    autoOpenProfiles: autoOpenProfiles
                )
                
                let profiles = try await service.createProfiles(config: config) { curr, tot, name in
                    Task { @MainActor in
                        self.progress = curr
                        self.total = tot
                        self.currentName = name
                    }
                }
                
                self.results = profiles
                self.isCreating = false
                self.showResults = true
                
                let successCount = profiles.filter { $0.success }.count
                let failCount = profiles.filter { !$0.success }.count
                
                if failCount == 0 {
                    showSuccess("Success!", "Created \(successCount) Chrome profile\(successCount > 1 ? "s" : "") successfully.")
                } else if successCount > 0 {
                    showInfo("Partially Complete", "Created \(successCount) profile\(successCount > 1 ? "s" : ""). \(failCount) failed.")
                } else {
                    showError("Failed", "Could not create any profiles. Please check permissions.")
                }
                
            } catch {
                self.isCreating = false
                showError("Error", error.localizedDescription)
            }
        }
    }
    
    func reset() {
        profileName = ""
        profileCount = "1"
        selectedDir = nil
        dirPath = ""
        showInChromeManager = true
        autoOpenProfiles = false
        results = []
        showResults = false
    }
    
    func openFolder() {
        if let dir = selectedDir {
            NSWorkspace.shared.open(dir)
        }
    }
    
    func incrementCount() {
        let current = countInt
        if current < 100 {
            profileCount = String(current + 1)
        }
    }
    
    func decrementCount() {
        let current = countInt
        if current > 1 {
            profileCount = String(current - 1)
        }
    }
    
    // MARK: - Alert Helpers
    private func showError(_ title: String, _ message: String) {
        alertTitle = title
        alertMessage = message
        alertType = .error
        showAlert = true
    }
    
    private func showSuccess(_ title: String, _ message: String) {
        alertTitle = title
        alertMessage = message
        alertType = .success
        showAlert = true
    }
    
    private func showInfo(_ title: String, _ message: String) {
        alertTitle = title
        alertMessage = message
        alertType = .info
        showAlert = true
    }
}