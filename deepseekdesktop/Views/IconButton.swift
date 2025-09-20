import SwiftUI

struct IconButton: View {
    let systemName: String
    let action: () -> Void
    
    init(_ systemName: String, action: @escaping () -> Void) {
        self.systemName = systemName
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 16, weight: .light))
                .padding(8)
                .background(
                    Circle()
                        .stroke(Color.primary.opacity(0.1), lineWidth: 0.5)
                )
        }
        .buttonStyle(PlainButtonStyle())
        .help(tooltipText)
    }
    
    private var tooltipText: String {
        switch systemName {
        case "paperclip": return "Bifoga fil"
        case "globe": return "Webbsökning"
        case "mic.fill": return "Taligenkänning"
        case "gearshape": return "Inställningar"
        case "plus": return "Lägg till minneslager"
        case "waveform": return "Skicka meddelande"
        default: return systemName
        }
    }
}