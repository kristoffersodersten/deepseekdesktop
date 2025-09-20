import SwiftUI

struct ChatInputView: View {
    @Binding var message: String
    var onSend: () -> Void
    
    @State private var isHovered = false
    @FocusState private var isFocused: Bool
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 12) {
            // Vänster ikoner
            HStack(spacing: 16) {
                IconButton("paperclip", action: {})
                IconButton("globe", action: {})
            }
            .padding(.leading, 12)
            
            // Textinput
            ZStack(alignment: .topLeading) {
                TextEditor(text: $message)
                    .focused($isFocused)
                    .font(.system(.body, design: .serif))
                    .frame(minHeight: 40, maxHeight: 120)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.primary.opacity(0.03))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(isHovered ? Color.primary.opacity(0.1) : Color.clear, lineWidth: 1)
                    )
                    .onHover { hovering in
                        withAnimation {
                            isHovered = hovering
                        }
                    }
                
                if message.isEmpty {
                    Text("Skriv ett meddelande...")
                        .font(.system(.body, design: .serif))
                        .foregroundColor(.secondary)
                        .padding(.top, 20)
                        .padding(.leading, 20)
                        .allowsHitTesting(false)
                }
            }
            
            // Höger ikoner
            HStack(spacing: 16) {
                IconButton("mic.fill", action: {})
                IconButton("waveform", action: onSend)
            }
            .padding(.trailing, 12)
        }
        .padding(.vertical, 12)
        .background(VisualEffectView(material: .underPageBackground, blendingMode: .behindWindow))
        .overlay(
            Group {
                if isFocused {
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.blue.opacity(0.2), lineWidth: 1)
                        .padding(.horizontal, 44)
                        .transition(.opacity)
                }
            }
        )
    }
}