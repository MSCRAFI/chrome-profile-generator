# Chrome Profile Generator

A modern macOS application built with SwiftUI that creates custom Chrome browser profile shortcuts with beautiful icons and flexible configuration options.

![Chrome Profile Generator](https://img.shields.io/badge/macOS-13.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## Features

✨ **Create Multiple Profiles** - Generate single or batch Chrome profile shortcuts  
🎨 **Custom Icons** - Beautiful gradient Chrome-style icons generated programmatically  
⚡ **Two Profile Types**:
- **Persistent** - Visible in Chrome's profile manager, persist after shortcut deletion
- **Temporary** - Hidden from Chrome, automatically cleaned up when shortcut is removed

🔧 **Flexible Configuration**:
- Custom profile names with automatic numbering for batches
- Choose destination folder for shortcuts
- Auto-open profiles after creation
- Progress tracking for batch operations

💻 **Native macOS Experience** - Built with SwiftUI for modern macOS integration

## Screenshots

### Main Interface
![Main Interface](screenshots/Screenshot%20-%201.png)
*Clean, modern interface for creating Chrome profiles*

### Profile Type Selection
![Profile Types](screenshots/Screenshot%20-%202.png)
*Choose between persistent and temporary profiles*

### Profile Creation in Progress
![Profile Creation](screenshots/Screenshot%20-%203.png)
*Real-time progress tracking during batch profile creation*

### Batch Creation
![Batch Creation](screenshots/Screenshot%20-%204.png)
*Create multiple profiles with automatic numbering*

### Success and Management
![Success View](screenshots/Screenshot%20-%205.png)
![Files](screenshots/Screenshot%20-%206.png)
*Profile creation complete with options to open or locate*

### Settings and Configuration
![Settings](screenshots/Screenshot%20-%202.png)
*Flexible configuration options for power users*

## Requirements

- macOS 13.0 (Ventura) or later
- Google Chrome installed
- Xcode 15+ (for building from source)

## Installation

### Option 1: Download Release (Recommended)
1. Download the latest release from the [Releases page](https://github.com/mscrafi/chrome-profile-generator/releases)
2. Unzip the downloaded file
3. Move `Chrome Profile Generator.app` to your Applications folder
4. Right-click and select "Open" for the first launch (to bypass Gatekeeper)

### Build from Source
```bash
git clone https://github.com/mscrafi/chrome-profile-generator.git
cd chrome-profile-generator
./scripts/build.sh bundle
```

The built app will be available in `build/Chrome Profile Generator.app`

## Usage

### Creating Profiles

1. **Launch the app** - Open Chrome Profile Generator from Applications
2. **Enter profile name** - Type a name for your profile(s)
3. **Set count** - Choose how many profiles to create (1-100)
4. **Select destination** - Pick where to save the shortcuts
5. **Choose profile type**:
   - **Persistent**: Profiles appear in Chrome's profile manager
   - **Temporary**: Hidden profiles that auto-cleanup
6. **Configure options**:
   - Toggle auto-open to launch profiles after creation
7. **Create** - Click the create button and watch the progress

### Profile Types Explained

#### Persistent Profiles
- Appear in Chrome's profile manager
- Remain in Chrome even if shortcut is deleted
- Best for long-term use
- Can be managed through Chrome settings

#### Temporary Profiles
- Hidden from Chrome's profile manager
- Automatically removed when shortcut is deleted
- Perfect for testing or temporary browsing
- Clean up automatically

### Managing Created Profiles

- **Launch**: Double-click any created shortcut to open Chrome with that profile
- **Remove**: Delete temporary profile shortcuts to auto-cleanup the profile data
- **Locate**: Use "Open Folder" button to view created shortcuts

## Building

### Prerequisites
- Xcode 15+ with Swift 5.9+
- macOS 13.0+ development environment

### Build Commands
```bash
# Development build and run
./scripts/build.sh run

# Release build only
./scripts/build.sh release

# Create app bundle with icon
./scripts/build.sh bundle

# Install to Applications
./scripts/build.sh install

# Clean build artifacts
./scripts/build.sh clean
```

### Build Script Features
- Automatic icon generation from Swift code
- App bundle creation with proper Info.plist
- Code signing ready structure
- Clean build artifact management

## Architecture

The app follows a clean SwiftUI architecture:

- **App.swift** - Main app entry point and window configuration
- **ContentView.swift** - Primary UI implementation with gradient themes
- **ViewModel.swift** - Business logic and state management
- **Models.swift** - Data structures and app theming
- **ChromeService.swift** - Chrome profile creation and management logic

### Key Components

- **ProfileConfig** - Configuration model for profile creation
- **ChromeService** - Handles Chrome integration and file operations
- **ProfileCleanupWatcher** - Monitors temporary profile shortcuts for auto-cleanup
- **AppTheme** - Centralized theming with gradient colors

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details.

### Development Setup
1. Fork the repository
2. Clone your fork
3. Create a feature branch
4. Make your changes
5. Test thoroughly on macOS
6. Submit a pull request

## Troubleshooting

### Chrome Not Found Error
- Ensure Google Chrome is installed in `/Applications/Google Chrome.app`
- Try reinstalling Chrome if the issue persists

### Permission Errors
- Make sure you have write permissions to the selected destination folder
- Try selecting a different destination (like Desktop or Documents)

### App Won't Open
- Right-click the app and select "Open" (first launch only)
- Check macOS security settings in System Preferences > Security & Privacy

### Icon Not Showing
- Icons are generated programmatically during the build process
- Rebuild the app bundle if icons are missing: `./scripts/build.sh bundle`

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built with SwiftUI and love for the macOS platform
- Chrome integration uses standard Chrome command-line parameters
- Icon design inspired by Google Chrome's visual identity

## Support

- 🐛 **Bug Reports**: [Open an issue](https://github.com/mscrafi/chrome-profile-generator/issues/new?template=bug_report.md)
- 💡 **Feature Requests**: [Open an issue](https://github.com/mscrafi/chrome-profile-generator/issues/new?template=feature_request.md)
- 💬 **Questions**: [Discussions](https://github.com/mscrafi/chrome-profile-generator/discussions)

---

Made with ❤️ for the macOS community