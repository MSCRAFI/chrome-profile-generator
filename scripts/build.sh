#!/bin/bash

APP_NAME="Chrome Profile Generator"
BUNDLE_ID="com.developer.chromeprofilegenerator"

generate_icon() {
    echo "🎨 Generating app icon..."
    
    local ICON_DIR="build/AppIcon.iconset"
    mkdir -p "$ICON_DIR"
    
    # Create icon generation script
    cat > /tmp/generate_icon.swift << 'ICONSCRIPT'
import AppKit

let sizes: [(Int, String)] = [
    (16, "16x16"),
    (32, "16x16@2x"),
    (32, "32x32"),
    (64, "32x32@2x"),
    (128, "128x128"),
    (256, "128x128@2x"),
    (256, "256x256"),
    (512, "256x256@2x"),
    (512, "512x512"),
    (1024, "512x512@2x")
]

func createIcon(size: Int) -> NSImage {
    let iconSize = CGFloat(size)
    let image = NSImage(size: NSSize(width: iconSize, height: iconSize))
    
    image.lockFocus()
    
    guard let context = NSGraphicsContext.current?.cgContext else {
        image.unlockFocus()
        return image
    }
    
    context.setShouldAntialias(true)
    context.setAllowsAntialiasing(true)
    
    let center = CGPoint(x: iconSize / 2, y: iconSize / 2)
    let scale = iconSize / 512.0
    
    let outerRadius = 215.0 * scale
    let middleRadius = 143.0 * scale
    let innerRadius = 77.0 * scale
    let coreRadius = 41.0 * scale
    
    // Background
    let bgRect = CGRect(x: iconSize * 0.08, y: iconSize * 0.08, 
                        width: iconSize * 0.84, height: iconSize * 0.84)
    let bgPath = CGPath(ellipseIn: bgRect, transform: nil)
    
    let bgGradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                 colors: [
                                    NSColor(red: 0.2, green: 0.4, blue: 0.95, alpha: 1).cgColor,
                                    NSColor(red: 0.5, green: 0.25, blue: 0.9, alpha: 1).cgColor
                                 ] as CFArray,
                                 locations: [0, 1])!
    
    context.saveGState()
    context.addPath(bgPath)
    context.clip()
    context.drawLinearGradient(bgGradient,
                                start: CGPoint(x: 0, y: iconSize),
                                end: CGPoint(x: iconSize, y: 0),
                                options: [])
    context.restoreGState()
    
    // Chrome segments
    let segments: [(NSColor, CGFloat, CGFloat)] = [
        (NSColor(red: 0.92, green: 0.26, blue: 0.21, alpha: 1), 90, 210),
        (NSColor(red: 0.98, green: 0.75, blue: 0.18, alpha: 1), 210, 330),
        (NSColor(red: 0.30, green: 0.69, blue: 0.31, alpha: 1), 330, 450),
    ]
    
    for (color, start, end) in segments {
        let path = CGMutablePath()
        path.move(to: center)
        path.addArc(center: center, radius: outerRadius,
                   startAngle: start * .pi / 180,
                   endAngle: end * .pi / 180,
                   clockwise: false)
        path.closeSubpath()
        
        context.saveGState()
        context.addPath(path)
        context.clip()
        
        let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                               colors: [color.cgColor, color.blended(withFraction: 0.2, of: .black)!.cgColor] as CFArray,
                               locations: [0, 1])!
        context.drawRadialGradient(grad, startCenter: center, startRadius: middleRadius,
                                    endCenter: center, endRadius: outerRadius, options: [])
        context.restoreGState()
    }
    
    // White middle
    context.setFillColor(NSColor.white.cgColor)
    context.fillEllipse(in: CGRect(x: center.x - middleRadius, y: center.y - middleRadius,
                                    width: middleRadius * 2, height: middleRadius * 2))
    
    // Blue inner
    let blueGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                               colors: [
                                NSColor(red: 0.26, green: 0.52, blue: 0.96, alpha: 1).cgColor,
                                NSColor(red: 0.20, green: 0.40, blue: 0.90, alpha: 1).cgColor
                               ] as CFArray,
                               locations: [0, 1])!
    
    context.saveGState()
    context.addEllipse(in: CGRect(x: center.x - innerRadius, y: center.y - innerRadius,
                                   width: innerRadius * 2, height: innerRadius * 2))
    context.clip()
    context.drawLinearGradient(blueGrad,
                                start: CGPoint(x: center.x, y: center.y + innerRadius),
                                end: CGPoint(x: center.x, y: center.y - innerRadius),
                                options: [])
    context.restoreGState()
    
    // White core
    context.setFillColor(NSColor.white.withAlphaComponent(0.9).cgColor)
    context.fillEllipse(in: CGRect(x: center.x - coreRadius, y: center.y - coreRadius,
                                    width: coreRadius * 2, height: coreRadius * 2))
    
    // Plus badge
    let badgeSize = 143.0 * scale
    let badgeX = center.x + outerRadius * 0.65
    let badgeY = center.y - outerRadius * 0.65
    
    // Badge border
    context.setFillColor(NSColor.white.cgColor)
    context.fillEllipse(in: CGRect(x: badgeX - badgeSize/2 - 4*scale, y: badgeY - badgeSize/2 - 4*scale,
                                    width: badgeSize + 8*scale, height: badgeSize + 8*scale))
    
    // Badge green
    let greenGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                colors: [
                                    NSColor(red: 0.30, green: 0.85, blue: 0.40, alpha: 1).cgColor,
                                    NSColor(red: 0.20, green: 0.70, blue: 0.30, alpha: 1).cgColor
                                ] as CFArray,
                                locations: [0, 1])!
    
    context.saveGState()
    context.addEllipse(in: CGRect(x: badgeX - badgeSize/2, y: badgeY - badgeSize/2,
                                   width: badgeSize, height: badgeSize))
    context.clip()
    context.drawLinearGradient(greenGrad,
                                start: CGPoint(x: badgeX, y: badgeY + badgeSize/2),
                                end: CGPoint(x: badgeX, y: badgeY - badgeSize/2),
                                options: [])
    context.restoreGState()
    
    // Plus sign
    let plusSize = badgeSize * 0.5
    let plusThick = badgeSize * 0.15
    
    context.setFillColor(NSColor.white.cgColor)
    context.fill(CGRect(x: badgeX - plusSize/2, y: badgeY - plusThick/2, width: plusSize, height: plusThick))
    context.fill(CGRect(x: badgeX - plusThick/2, y: badgeY - plusSize/2, width: plusThick, height: plusSize))
    
    image.unlockFocus()
    return image
}

let outputDir = CommandLine.arguments[1]

for (size, name) in sizes {
    let image = createIcon(size: size)
    let filename = "\(outputDir)/icon_\(name).png"
    
    if let tiffData = image.tiffRepresentation,
       let bitmap = NSBitmapImageRep(data: tiffData),
       let pngData = bitmap.representation(using: .png, properties: [:]) {
        try? pngData.write(to: URL(fileURLWithPath: filename))
        print("Created: \(filename)")
    }
}
ICONSCRIPT
    
    # Run icon generator
    swift /tmp/generate_icon.swift "$ICON_DIR"
    
    # Convert iconset to icns
    if [ -d "$ICON_DIR" ]; then
        iconutil -c icns "$ICON_DIR" -o "build/AppIcon.icns" 2>/dev/null || {
            echo "⚠️  iconutil failed, using fallback method"
            # Fallback: just use the 512x512 as icns
            cp "$ICON_DIR/icon_512x512.png" "build/AppIcon.icns" 2>/dev/null || true
        }
    fi
    
    rm -rf "$ICON_DIR"
    rm -f /tmp/generate_icon.swift
    
    echo "✅ Icon generated"
}

case "$1" in
    run)
        echo "🔨 Building and running..."
        swift build && .build/debug/ChromeProfileGenerator
        ;;
        
    release)
        echo "🔨 Building release..."
        swift build -c release
        echo "✅ Built: .build/release/ChromeProfileGenerator"
        ;;
        
    bundle)
        echo "📦 Creating app bundle..."
        swift build -c release || exit 1
        
        rm -rf "build/$APP_NAME.app"
        mkdir -p "build/$APP_NAME.app/Contents/MacOS"
        mkdir -p "build/$APP_NAME.app/Contents/Resources"
        
        # Generate icon
        generate_icon
        
        # Copy executable
        cp .build/release/ChromeProfileGenerator "build/$APP_NAME.app/Contents/MacOS/"
        
        # Copy icon if exists
        if [ -f "build/AppIcon.icns" ]; then
            cp "build/AppIcon.icns" "build/$APP_NAME.app/Contents/Resources/"
        fi
        
        # Create Info.plist
        cat > "build/$APP_NAME.app/Contents/Info.plist" << PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>ChromeProfileGenerator</string>
    <key>CFBundleIconFile</key>
    <string>AppIcon</string>
    <key>CFBundleIconName</key>
    <string>AppIcon</string>
    <key>CFBundleIdentifier</key>
    <string>$BUNDLE_ID</string>
    <key>CFBundleName</key>
    <string>$APP_NAME</string>
    <key>CFBundleDisplayName</key>
    <string>$APP_NAME</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>2.0</string>
    <key>CFBundleVersion</key>
    <string>2</string>
    <key>LSMinimumSystemVersion</key>
    <string>13.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>LSApplicationCategoryType</key>
    <string>public.app-category.developer-tools</string>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
</dict>
</plist>
PLIST
        
        echo "APPL????" > "build/$APP_NAME.app/Contents/PkgInfo"
        
        echo ""
        echo "✅ App bundle created: build/$APP_NAME.app"
        echo ""
        open build
        ;;
        
    install)
        ./build.sh bundle || exit 1
        cp -r "build/$APP_NAME.app" /Applications/
        echo "✅ Installed to /Applications"
        ;;
        
    clean)
        rm -rf .build build
        echo "✅ Cleaned"
        ;;
        
    *)
        echo "Chrome Profile Generator - Build Script"
        echo ""
        echo "Usage: ./build.sh [command]"
        echo ""
        echo "Commands:"
        echo "  run      Build and run (debug)"
        echo "  release  Build release version"
        echo "  bundle   Create .app bundle with icon"
        echo "  install  Install to /Applications"
        echo "  clean    Remove build files"
        ;;
esac