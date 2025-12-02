import SwiftUI
import AppKit

// Main app entry point
@main
struct ChromeProfileGeneratorApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 580, minHeight: 680)
                .frame(maxWidth: 650, maxHeight: 800)
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        setAppIcon()
        
        if let window = NSApplication.shared.windows.first {
            window.titlebarAppearsTransparent = true
            window.isMovableByWindowBackground = true
            window.backgroundColor = NSColor(white: 0.1, alpha: 1)
            window.center()
            window.minSize = NSSize(width: 580, height: 680)
        }
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }
    
    private func setAppIcon() {
        let iconSize: CGFloat = 512
        let image = NSImage(size: NSSize(width: iconSize, height: iconSize))
        
        image.lockFocus()
        
        guard let context = NSGraphicsContext.current?.cgContext else {
            image.unlockFocus()
            return
        }
        
        // Enable anti-aliasing
        context.setShouldAntialias(true)
        context.setAllowsAntialiasing(true)
        
        let center = CGPoint(x: iconSize / 2, y: iconSize / 2)
        let outerRadius: CGFloat = iconSize * 0.42
        let middleRadius: CGFloat = iconSize * 0.28
        let innerRadius: CGFloat = iconSize * 0.15
        let coreRadius: CGFloat = iconSize * 0.08
        
        // Draw shadow
        context.saveGState()
        context.setShadow(offset: CGSize(width: 0, height: -10), blur: 30, color: NSColor.black.withAlphaComponent(0.4).cgColor)
        
        // Background circle with gradient
        let bgPath = CGPath(ellipseIn: CGRect(x: iconSize * 0.08, y: iconSize * 0.08, 
                                               width: iconSize * 0.84, height: iconSize * 0.84), transform: nil)
        
        let bgGradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                     colors: [
                                        NSColor(red: 0.2, green: 0.4, blue: 0.95, alpha: 1).cgColor,
                                        NSColor(red: 0.5, green: 0.25, blue: 0.9, alpha: 1).cgColor
                                     ] as CFArray,
                                     locations: [0, 1])!
        
        context.addPath(bgPath)
        context.clip()
        context.drawLinearGradient(bgGradient,
                                    start: CGPoint(x: 0, y: iconSize),
                                    end: CGPoint(x: iconSize, y: 0),
                                    options: [])
        context.resetClip()
        context.restoreGState()
        
        // Chrome-style colored segments
        let segments: [(color: NSColor, startAngle: CGFloat, endAngle: CGFloat)] = [
            (NSColor(red: 0.92, green: 0.26, blue: 0.21, alpha: 1), 90, 210),    // Red
            (NSColor(red: 0.98, green: 0.75, blue: 0.18, alpha: 1), 210, 330),   // Yellow
            (NSColor(red: 0.30, green: 0.69, blue: 0.31, alpha: 1), 330, 450),   // Green
        ]
        
        for segment in segments {
            let path = CGMutablePath()
            path.move(to: center)
            path.addArc(center: center, radius: outerRadius,
                       startAngle: segment.startAngle * .pi / 180,
                       endAngle: segment.endAngle * .pi / 180,
                       clockwise: false)
            path.closeSubpath()
            
            context.saveGState()
            context.addPath(path)
            context.clip()
            
            // Add gradient to each segment
            let segmentGradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                              colors: [
                                                segment.color.cgColor,
                                                segment.color.blended(withFraction: 0.2, of: .black)!.cgColor
                                              ] as CFArray,
                                              locations: [0, 1])!
            
            context.drawRadialGradient(segmentGradient,
                                        startCenter: center,
                                        startRadius: middleRadius,
                                        endCenter: center,
                                        endRadius: outerRadius,
                                        options: [])
            context.restoreGState()
        }
        
        // White middle ring
        context.saveGState()
        let middleRingPath = CGMutablePath()
        middleRingPath.addEllipse(in: CGRect(x: center.x - middleRadius, y: center.y - middleRadius,
                                              width: middleRadius * 2, height: middleRadius * 2))
        context.addPath(middleRingPath)
        context.setFillColor(NSColor.white.cgColor)
        context.fillPath()
        context.restoreGState()
        
        // Blue inner circle
        context.saveGState()
        let innerPath = CGMutablePath()
        innerPath.addEllipse(in: CGRect(x: center.x - innerRadius, y: center.y - innerRadius,
                                         width: innerRadius * 2, height: innerRadius * 2))
        
        let blueGradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                       colors: [
                                        NSColor(red: 0.26, green: 0.52, blue: 0.96, alpha: 1).cgColor,
                                        NSColor(red: 0.20, green: 0.40, blue: 0.90, alpha: 1).cgColor
                                       ] as CFArray,
                                       locations: [0, 1])!
        
        context.addPath(innerPath)
        context.clip()
        context.drawLinearGradient(blueGradient,
                                    start: CGPoint(x: center.x, y: center.y + innerRadius),
                                    end: CGPoint(x: center.x, y: center.y - innerRadius),
                                    options: [])
        context.restoreGState()
        
        // White core highlight
        context.saveGState()
        let corePath = CGMutablePath()
        corePath.addEllipse(in: CGRect(x: center.x - coreRadius, y: center.y - coreRadius,
                                        width: coreRadius * 2, height: coreRadius * 2))
        context.addPath(corePath)
        context.setFillColor(NSColor.white.withAlphaComponent(0.9).cgColor)
        context.fillPath()
        context.restoreGState()
        
        // Plus badge
        let badgeSize: CGFloat = iconSize * 0.28
        let badgeCenter = CGPoint(x: center.x + outerRadius * 0.65, y: center.y - outerRadius * 0.65)
        
        // Badge shadow
        context.saveGState()
        context.setShadow(offset: CGSize(width: 0, height: -4), blur: 10, color: NSColor.black.withAlphaComponent(0.3).cgColor)
        
        // Badge white border
        let badgeBorderPath = CGMutablePath()
        badgeBorderPath.addEllipse(in: CGRect(x: badgeCenter.x - badgeSize/2 - 4, y: badgeCenter.y - badgeSize/2 - 4,
                                               width: badgeSize + 8, height: badgeSize + 8))
        context.addPath(badgeBorderPath)
        context.setFillColor(NSColor.white.cgColor)
        context.fillPath()
        context.restoreGState()
        
        // Badge green background
        context.saveGState()
        let badgePath = CGMutablePath()
        badgePath.addEllipse(in: CGRect(x: badgeCenter.x - badgeSize/2, y: badgeCenter.y - badgeSize/2,
                                         width: badgeSize, height: badgeSize))
        
        let greenGradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                        colors: [
                                            NSColor(red: 0.30, green: 0.85, blue: 0.40, alpha: 1).cgColor,
                                            NSColor(red: 0.20, green: 0.70, blue: 0.30, alpha: 1).cgColor
                                        ] as CFArray,
                                        locations: [0, 1])!
        
        context.addPath(badgePath)
        context.clip()
        context.drawLinearGradient(greenGradient,
                                    start: CGPoint(x: badgeCenter.x, y: badgeCenter.y + badgeSize/2),
                                    end: CGPoint(x: badgeCenter.x, y: badgeCenter.y - badgeSize/2),
                                    options: [])
        context.restoreGState()
        
        // Plus sign
        let plusSize: CGFloat = badgeSize * 0.5
        let plusThickness: CGFloat = badgeSize * 0.15
        
        context.setFillColor(NSColor.white.cgColor)
        
        // Horizontal bar
        let hBar = CGRect(x: badgeCenter.x - plusSize/2, y: badgeCenter.y - plusThickness/2,
                          width: plusSize, height: plusThickness)
        context.fill(hBar)
        
        // Vertical bar
        let vBar = CGRect(x: badgeCenter.x - plusThickness/2, y: badgeCenter.y - plusSize/2,
                          width: plusThickness, height: plusSize)
        context.fill(vBar)
        
        image.unlockFocus()
        
        // Set as app icon
        NSApplication.shared.applicationIconImage = image
    }
}