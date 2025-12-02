# Contributing to Chrome Profile Generator

Thank you for your interest in contributing to Chrome Profile Generator! This document provides guidelines and information for contributors.

## 🚀 Getting Started

### Prerequisites
- macOS 13.0 (Ventura) or later
- Xcode 15+ with Swift 5.9+
- Google Chrome installed for testing
- Git for version control

### Development Setup
1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/yourusername/ChromeProfileGenerator.git
   cd ChromeProfileGenerator
   ```
3. Build and test the app:
   ```bash
   ./scripts/build.sh run
   ```

## 🔧 Development Workflow

### Building the Project
```bash
# Development build and run
./scripts/build.sh run

# Release build only  
./scripts/build.sh release

# Create app bundle with icon
./scripts/build.sh bundle

# Clean build artifacts
./scripts/build.sh clean
```

### Code Structure
```
ChromeProfileGenerator/
├── Sources/ChromeProfileGenerator/
│   ├── App.swift              # Main app entry point
│   ├── ContentView.swift      # Primary UI implementation
│   ├── ViewModel.swift        # Business logic and state management
│   ├── Models.swift           # Data structures and theming
│   └── ChromeService.swift    # Chrome integration logic
├── scripts/
│   └── build.sh               # Build and packaging script
├── Package.swift              # Swift Package Manager configuration
└── README.md
```

### Architecture Guidelines
- **SwiftUI First**: Use SwiftUI for all UI components
- **MVVM Pattern**: Separate views, view models, and models
- **Async/Await**: Use modern Swift concurrency for async operations
- **Single Responsibility**: Keep classes and functions focused
- **Clean Separation**: UI logic in views, business logic in view models

## 📝 Coding Standards

### Swift Style Guide
- Follow [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Use meaningful variable and function names
- Add documentation comments for public APIs
- Keep functions under 50 lines when possible
- Use `// MARK: -` to organize code sections

### Code Formatting
```swift
// Good: Clear, descriptive naming
func createChromeProfile(name: String, isTemporary: Bool) throws -> CreatedProfile

// Good: Proper use of MARK comments
// MARK: - Profile Creation

// Good: Documentation for complex logic
/// Creates a Chrome profile with the specified configuration
/// - Parameter config: The profile configuration settings
/// - Returns: Array of created profile results
/// - Throws: ChromeServiceError if Chrome is not installed
```

### Error Handling
- Use Swift's error handling with proper error types
- Provide meaningful error messages to users
- Log errors appropriately for debugging
- Handle edge cases gracefully

## 🧪 Testing

### Manual Testing Checklist
- [ ] App launches successfully
- [ ] Profile creation works with various names
- [ ] Batch profile creation (2-10 profiles)
- [ ] Both persistent and temporary profile types
- [ ] Directory selection works correctly
- [ ] Progress tracking during creation
- [ ] Error handling (invalid input, Chrome not found)
- [ ] Icon generation works correctly
- [ ] Shortcuts launch Chrome properly

### Testing Different Scenarios
1. **Chrome Not Installed**: Test error handling
2. **Invalid Permissions**: Test with read-only directories
3. **Special Characters**: Test profile names with unicode/special chars
4. **Large Batches**: Test creating 50+ profiles
5. **Duplicate Names**: Test handling of existing profiles

## 🐛 Bug Reports

When reporting bugs, please include:
- **macOS Version**: (e.g., macOS 14.0)
- **Chrome Version**: (Help → About Google Chrome)
- **App Version**: (if built from source, include commit hash)
- **Steps to Reproduce**: Detailed steps to trigger the bug
- **Expected Behavior**: What should have happened
- **Actual Behavior**: What actually happened
- **Screenshots**: If applicable
- **Console Logs**: Any relevant error messages

### Bug Report Template
```markdown
**Bug Description**
A clear description of what the bug is.

**To Reproduce**
1. Go to '...'
2. Click on '....'
3. See error

**Expected behavior**
A clear description of what you expected to happen.

**Screenshots**
If applicable, add screenshots.

**Environment:**
- macOS Version: [e.g., 14.0]
- Chrome Version: [e.g., 119.0.6045.159]
- App Version: [e.g., commit abc123]

**Additional context**
Any other context about the problem.
```

## ✨ Feature Requests

We welcome feature ideas! Please:
1. Check existing issues to avoid duplicates
2. Describe the problem your feature would solve
3. Provide a detailed description of the proposed solution
4. Consider the impact on existing users
5. Think about implementation complexity

### Feature Request Template
```markdown
**Is your feature request related to a problem?**
A clear description of what the problem is.

**Describe the solution you'd like**
A clear description of what you want to happen.

**Describe alternatives you've considered**
Alternative solutions or features you've considered.

**Additional context**
Any other context, mockups, or screenshots.
```

## 🔄 Pull Request Process

### Before Submitting
1. **Test Thoroughly**: Ensure your changes work on macOS 13.0+
2. **Update Documentation**: Update README.md if needed
3. **Clean Code**: Remove debug prints, commented code
4. **Build Successfully**: Ensure `./scripts/build.sh bundle` works
5. **Follow Conventions**: Match existing code style

### Pull Request Guidelines
1. **Create a Branch**: Use descriptive branch names
   ```bash
   git checkout -b feature/add-profile-templates
   git checkout -b fix/icon-generation-error
   ```

2. **Write Good Commits**: Use clear, descriptive commit messages
   ```bash
   git commit -m "Add support for profile templates

   - Add template selection UI to ContentView
   - Implement template storage in Models
   - Update ViewModel to handle template creation
   - Add unit tests for template functionality"
   ```

3. **Keep PRs Focused**: One feature/fix per pull request
4. **Update Documentation**: Include relevant documentation updates
5. **Test Instructions**: Provide clear testing instructions

### PR Review Process
1. **Automated Checks**: Ensure code builds successfully
2. **Code Review**: Maintainers will review code quality and design
3. **Testing**: Changes will be tested on multiple macOS versions
4. **Feedback**: Address any requested changes
5. **Merge**: Once approved, changes will be merged

## 🎯 Areas for Contribution

### High Priority
- **Unit Tests**: Add comprehensive test coverage
- **Accessibility**: Improve VoiceOver and accessibility support
- **Localization**: Add support for multiple languages
- **Performance**: Optimize large batch profile creation

### Medium Priority
- **Profile Templates**: Pre-configured profile settings
- **Advanced Options**: More Chrome launch parameters
- **Export/Import**: Save and restore profile configurations
- **Themes**: Additional UI themes and customization

### Good First Issues
- **Documentation**: Improve code comments and README
- **Error Messages**: Make error messages more user-friendly
- **UI Polish**: Small interface improvements
- **Build Scripts**: Enhance build and packaging scripts

## 📋 Release Process

### Versioning
We use semantic versioning (SemVer):
- **MAJOR.MINOR.PATCH** (e.g., 2.1.0)
- **Major**: Breaking changes
- **Minor**: New features (backward compatible)
- **Patch**: Bug fixes (backward compatible)

### Release Checklist
- [ ] Update version in Package.swift and build.sh
- [ ] Test on multiple macOS versions
- [ ] Update CHANGELOG.md
- [ ] Create GitHub release with release notes
- [ ] Update README.md if needed

## 📞 Communication

### Questions and Discussions
- **GitHub Discussions**: For general questions and ideas
- **GitHub Issues**: For bugs and feature requests
- **Pull Request Comments**: For code-specific discussions

### Code of Conduct
- Be respectful and inclusive
- Provide constructive feedback
- Help newcomers learn and contribute
- Focus on what's best for the project and community

## 🙏 Recognition

Contributors will be recognized in:
- GitHub contributors list
- Release notes for significant contributions
- README.md acknowledgments section

Thank you for contributing to Chrome Profile Generator! 🎉