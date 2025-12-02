import SwiftUI

struct ContentView: View {
    @StateObject private var vm = ViewModel()
    @State private var isHovering = false
    
    var body: some View {
        ZStack {
            // Background
            backgroundGradient
            
            VStack(spacing: 0) {
                // Custom Title Bar
                titleBar
                
                // Main Content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // App Logo & Header
                        headerSection
                        
                        // Input Card
                        inputCard
                        
                        // Options Card
                        optionsCard
                        
                        // Preview Section
                        if vm.isValid {
                            previewSection
                        }
                        
                        // Create Button
                        createButton
                        
                        // Results Section
                        if vm.showResults {
                            resultsSection
                        }
                        
                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 28)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                }
            }
            
            // Progress Overlay
            if vm.isCreating {
                progressOverlay
            }
        }
        .alert(vm.alertTitle, isPresented: $vm.showAlert) {
            Button("OK", role: .cancel) {}
            if vm.alertType == .success {
                Button("Open Folder") { vm.openFolder() }
            }
        } message: {
            Text(vm.alertMessage)
        }
    }
    
    // MARK: - Background
    var backgroundGradient: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.08, blue: 0.12),
                    Color(red: 0.12, green: 0.10, blue: 0.18)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            // Subtle pattern overlay
            GeometryReader { geo in
                Canvas { context, size in
                    for i in stride(from: 0, to: size.width, by: 30) {
                        for j in stride(from: 0, to: size.height, by: 30) {
                            let rect = CGRect(x: i, y: j, width: 1, height: 1)
                            context.fill(Path(ellipseIn: rect), with: .color(.white.opacity(0.02)))
                        }
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
    
    // MARK: - Title Bar
    var titleBar: some View {
        HStack {
            Spacer()
        }
        .frame(height: 28)
        .background(Color.black.opacity(0.3))
    }
    
    // MARK: - Header Section
    var headerSection: some View {
        VStack(spacing: 16) {
            // App Logo
            ZStack {
                // Outer glow
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color.blue.opacity(0.3),
                                Color.purple.opacity(0.1),
                                Color.clear
                            ],
                            center: .center,
                            startRadius: 20,
                            endRadius: 60
                        )
                    )
                    .frame(width: 120, height: 120)
                
                // Main icon container
                ZStack {
                    // Background circle
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.2, green: 0.4, blue: 0.9),
                                    Color(red: 0.5, green: 0.2, blue: 0.9)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 72, height: 72)
                    
                    // Chrome-like icon
                    ZStack {
                        // Outer ring segments
                        Circle()
                            .trim(from: 0, to: 0.33)
                            .stroke(Color.red.opacity(0.9), lineWidth: 8)
                            .frame(width: 44, height: 44)
                            .rotationEffect(.degrees(-30))
                        
                        Circle()
                            .trim(from: 0, to: 0.33)
                            .stroke(Color.yellow.opacity(0.9), lineWidth: 8)
                            .frame(width: 44, height: 44)
                            .rotationEffect(.degrees(90))
                        
                        Circle()
                            .trim(from: 0, to: 0.33)
                            .stroke(Color.green.opacity(0.9), lineWidth: 8)
                            .frame(width: 44, height: 44)
                            .rotationEffect(.degrees(210))
                        
                        // Center circle
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 20, height: 20)
                        
                        Circle()
                            .fill(Color.white)
                            .frame(width: 10, height: 10)
                    }
                    
                    // Plus badge
                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 24, height: 24)
                        
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.green, Color.green.opacity(0.8)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 20, height: 20)
                        
                        Image(systemName: "plus")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .offset(x: 26, y: 26)
                }
            }
            
            // App Title
            VStack(spacing: 6) {
                Text("Chrome Profile Generator")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Text("Create and manage multiple Chrome profiles with ease")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.5))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.bottom, 8)
    }
    
    // MARK: - Input Card
    var inputCard: some View {
        VStack(spacing: 18) {
            // Section Header
            HStack {
                Image(systemName: "rectangle.and.pencil.and.ellipsis")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.blue)
                
                Text("Profile Details")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
            }
            
            // Profile Name
            VStack(alignment: .leading, spacing: 8) {
                Text("Profile Name")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.6))
                
                HStack(spacing: 12) {
                    Image(systemName: "person.crop.circle")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.4))
                    
                    TextField("Enter profile name", text: $vm.profileName)
                        .textFieldStyle(.plain)
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                }
                .padding(14)
                .background(AppTheme.inputBackground)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(vm.profileName.isEmpty ? Color.clear : Color.blue.opacity(0.5), lineWidth: 1)
                )
            }
            
            // Number of Profiles
            VStack(alignment: .leading, spacing: 8) {
                Text("Number of Profiles")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.6))
                
                HStack(spacing: 12) {
                    Image(systemName: "number.square")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.4))
                    
                    TextField("1", text: $vm.profileCount)
                        .textFieldStyle(.plain)
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                    
                    // Stepper buttons
                    HStack(spacing: 4) {
                        Button(action: vm.decrementCount) {
                            Image(systemName: "minus")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(6)
                        }
                        .buttonStyle(.plain)
                        
                        Button(action: vm.incrementCount) {
                            Image(systemName: "plus")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(6)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(14)
                .background(AppTheme.inputBackground)
                .cornerRadius(10)
            }
            
            // Directory Selection
            VStack(alignment: .leading, spacing: 8) {
                Text("Save Location")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.6))
                
                HStack(spacing: 12) {
                    Image(systemName: "folder.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.yellow.opacity(0.8))
                    
                    Text(vm.dirPath.isEmpty ? "Select destination folder" : vm.dirPath)
                        .font(.system(size: 13))
                        .foregroundColor(vm.dirPath.isEmpty ? .white.opacity(0.4) : .white.opacity(0.8))
                        .lineLimit(1)
                        .truncationMode(.middle)
                    
                    Spacer()
                    
                    Button(action: vm.selectDirectory) {
                        HStack(spacing: 6) {
                            Image(systemName: "folder.badge.plus")
                                .font(.system(size: 12))
                            Text("Browse")
                                .font(.system(size: 12, weight: .medium))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            LinearGradient(
                                colors: [Color.blue, Color.blue.opacity(0.8)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .cornerRadius(8)
                    }
                    .buttonStyle(.plain)
                }
                .padding(14)
                .background(AppTheme.inputBackground)
                .cornerRadius(10)
            }
        }
        .padding(20)
        .background(AppTheme.cardBackground)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.cardBorder, lineWidth: 1)
        )
    }
    
    // MARK: - Options Card
    var optionsCard: some View {
        VStack(spacing: 18) {
            // Section Header
            HStack {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.purple)
                
                Text("Options")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
            }
            
            // Profile Visibility Toggle
            OptionToggle(
                isOn: $vm.showInChromeManager,
                icon: vm.showInChromeManager ? "eye.fill" : "eye.slash.fill",
                iconColor: vm.showInChromeManager ? .green : .orange,
                title: "Show in Chrome Profile Manager",
                description: vm.showInChromeManager 
                    ? "Profiles will appear in Chrome's profile switcher"
                    : "Profiles are hidden and temporary (deleted with shortcut)"
            )
            
            Divider()
                .background(Color.white.opacity(0.1))
            
            // Auto Open Toggle
            OptionToggle(
                isOn: $vm.autoOpenProfiles,
                icon: vm.autoOpenProfiles ? "bolt.fill" : "bolt.slash.fill",
                iconColor: vm.autoOpenProfiles ? .yellow : .gray,
                title: "Open Profile After Creation",
                description: vm.autoOpenProfiles
                    ? "First created profile will open automatically"
                    : "Profiles won't open automatically after creation"
            )
            
            // Profile Type Indicator
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(vm.profileType == .persistent ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
                        .frame(width: 36, height: 36)
                    
                    Image(systemName: vm.profileType.icon)
                        .font(.system(size: 16))
                        .foregroundColor(vm.profileType == .persistent ? .green : .orange)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Profile Type: \(vm.profileType.rawValue)")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text(vm.profileType.description)
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.5))
                        .lineLimit(2)
                }
                
                Spacer()
            }
            .padding(12)
            .background(Color.white.opacity(0.03))
            .cornerRadius(10)
        }
        .padding(20)
        .background(AppTheme.cardBackground)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.cardBorder, lineWidth: 1)
        )
    }
    
    // MARK: - Preview Section
    var previewSection: some View {
        VStack(spacing: 14) {
            HStack {
                Image(systemName: "eye.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.cyan)
                
                Text("Preview")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(vm.countInt) profile\(vm.countInt > 1 ? "s" : "")")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.5))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(8)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    let names = ProfileConfig(
                        name: vm.profileName,
                        count: min(vm.countInt, 6),
                        directory: nil,
                        showInChromeManager: true,
                        autoOpenProfiles: false
                    ).profileNames()
                    
                    ForEach(names, id: \.self) { name in
                        ProfileChip(name: name, isTemporary: !vm.showInChromeManager)
                    }
                    
                    if vm.countInt > 6 {
                        Text("+\(vm.countInt - 6) more")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.white.opacity(0.4))
                            .padding(.horizontal, 12)
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .padding(16)
        .background(AppTheme.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.cyan.opacity(0.3), lineWidth: 1)
        )
    }
    
    // MARK: - Create Button
    var createButton: some View {
        Button(action: vm.create) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Text("Create \(vm.countInt) Profile\(vm.countInt > 1 ? "s" : "")")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                Group {
                    if vm.isValid {
                        LinearGradient(
                            colors: AppTheme.primaryGradient,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    } else {
                        Color.gray.opacity(0.3)
                    }
                }
            )
            .cornerRadius(14)
            .shadow(color: vm.isValid ? Color.blue.opacity(0.3) : Color.clear, radius: 10, y: 5)
        }
        .buttonStyle(.plain)
        .disabled(!vm.isValid)
        .scaleEffect(isHovering && vm.isValid ? 1.02 : 1.0)
        .animation(.spring(response: 0.3), value: isHovering)
        .onHover { hovering in
            isHovering = hovering
        }
    }
    
    // MARK: - Results Section
    var resultsSection: some View {
        VStack(spacing: 14) {
            HStack {
                let successCount = vm.results.filter { $0.success }.count
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 14))
                    .foregroundColor(.green)
                
                Text("Created \(successCount) Profile\(successCount > 1 ? "s" : "")")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: vm.reset) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 10))
                        Text("Reset")
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundColor(.blue)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(6)
                }
                .buttonStyle(.plain)
                
                Button(action: vm.openFolder) {
                    HStack(spacing: 4) {
                        Image(systemName: "folder.fill")
                            .font(.system(size: 10))
                        Text("Open")
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundColor(.green)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(6)
                }
                .buttonStyle(.plain)
            }
            
            VStack(spacing: 6) {
                ForEach(vm.results.prefix(5)) { result in
                    ResultRow(result: result)
                }
                
                if vm.results.count > 5 {
                    Text("+ \(vm.results.count - 5) more profiles created")
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.4))
                        .padding(.top, 4)
                }
            }
        }
        .padding(18)
        .background(Color.green.opacity(0.08))
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.green.opacity(0.2), lineWidth: 1)
        )
    }
    
    // MARK: - Progress Overlay
    var progressOverlay: some View {
        ZStack {
            Color.black.opacity(0.85)
                .ignoresSafeArea()
            
            VStack(spacing: 28) {
                // Animated Progress Ring
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.1), lineWidth: 6)
                        .frame(width: 100, height: 100)
                    
                    Circle()
                        .trim(from: 0, to: vm.progressPercent)
                        .stroke(
                            AngularGradient(
                                colors: [.blue, .purple, .blue],
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 6, lineCap: .round)
                        )
                        .frame(width: 100, height: 100)
                        .rotationEffect(.degrees(-90))
                        .animation(.easeInOut(duration: 0.3), value: vm.progressPercent)
                    
                    VStack(spacing: 2) {
                        Text("\(vm.progress)")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("of \(vm.total)")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.5))
                    }
                }
                
                VStack(spacing: 8) {
                    Text("Creating Profiles...")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text(vm.currentName)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.blue)
                        .lineLimit(1)
                }
                
                // Progress Bar
                VStack(spacing: 6) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.white.opacity(0.1))
                            
                            RoundedRectangle(cornerRadius: 4)
                                .fill(
                                    LinearGradient(
                                        colors: [.blue, .purple],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: geo.size.width * vm.progressPercent)
                                .animation(.easeInOut(duration: 0.3), value: vm.progressPercent)
                        }
                    }
                    .frame(height: 8)
                    .frame(width: 240)
                    
                    Text("\(Int(vm.progressPercent * 100))%")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.5))
                }
            }
            .padding(44)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.12, green: 0.12, blue: 0.16))
                    .shadow(color: .black.opacity(0.5), radius: 30)
            )
        }
    }
}

// MARK: - Supporting Views

struct OptionToggle: View {
    @Binding var isOn: Bool
    let icon: String
    let iconColor: Color
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 36, height: 36)
                
                Image(systemName: icon)
                    .font(.system(size: 15))
                    .foregroundColor(iconColor)
            }
            
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white)
                
                Text(description)
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.45))
                    .lineLimit(2)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .toggleStyle(.switch)
                .scaleEffect(0.8)
                .tint(.blue)
        }
    }
}

struct ProfileChip: View {
    let name: String
    let isTemporary: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(isTemporary ? Color.orange.opacity(0.3) : Color.blue.opacity(0.3))
                    .frame(width: 22, height: 22)
                
                Image(systemName: isTemporary ? "clock" : "person.fill")
                    .font(.system(size: 10))
                    .foregroundColor(isTemporary ? .orange : .blue)
            }
            
            Text(name)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(
            LinearGradient(
                colors: isTemporary 
                    ? [Color.orange.opacity(0.15), Color.orange.opacity(0.1)]
                    : [Color.blue.opacity(0.15), Color.purple.opacity(0.1)],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(isTemporary ? Color.orange.opacity(0.3) : Color.blue.opacity(0.3), lineWidth: 1)
        )
    }
}

struct ResultRow: View {
    let result: CreatedProfile
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(result.success ? Color.green.opacity(0.2) : Color.red.opacity(0.2))
                    .frame(width: 28, height: 28)
                
                Image(systemName: result.success ? "checkmark" : "xmark")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(result.success ? .green : .red)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(result.name)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                
                if result.isTemporary {
                    Text("Temporary")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.orange)
                }
            }
            
            Spacer()
            
            if result.success {
                Text("Created")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.green.opacity(0.8))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(4)
            } else {
                Text("Failed")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.red.opacity(0.8))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(4)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.03))
        .cornerRadius(10)
    }
}