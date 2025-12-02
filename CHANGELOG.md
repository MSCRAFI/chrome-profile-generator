# Changelog

All notable changes to Chrome Profile Generator will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2024-12-03

### Added
- Clean open source project structure with proper documentation
- Comprehensive README.md with installation and usage instructions
- CONTRIBUTING.md with development guidelines and contribution process
- MIT License for open source distribution
- Proper .gitignore for Swift/Xcode projects
- Enhanced build script with better error handling and colored output
- Improved code documentation throughout all source files
- Professional app icon generation with Chrome-inspired design
- Support for both persistent and temporary Chrome profiles
- Batch profile creation (1-100 profiles)
- Custom shortcut generation with proper app bundles
- Progress tracking during profile creation
- Auto-cleanup system for temporary profiles
- Modern SwiftUI interface with gradient themes
- Native macOS integration and menu customization

### Changed
- Reorganized project structure without version numbers in directory names
- Enhanced error handling and user feedback
- Improved code organization with better separation of concerns
- Updated to use modern Swift concurrency (async/await)
- Refined UI with better accessibility and user experience

### Technical Details
- Built with Swift 5.9+ and SwiftUI for macOS 13.0+
- Uses Swift Package Manager for dependency management
- Implements MVVM architecture pattern
- Includes comprehensive error handling and validation
- Professional build and distribution pipeline

## [1.x.x] - Previous Versions

### Historical
- Initial development versions
- Basic Chrome profile creation functionality
- Early UI iterations and feature development

---

## Release Process

1. Update version numbers in:
   - `Package.swift`
   - `scripts/build.sh`
   - `CHANGELOG.md`

2. Test on multiple macOS versions:
   - macOS 13.0 (minimum supported)
   - macOS 14.0+

3. Create GitHub release with:
   - Release notes based on changelog
   - Signed app bundle
   - Source code archives

4. Update documentation if needed