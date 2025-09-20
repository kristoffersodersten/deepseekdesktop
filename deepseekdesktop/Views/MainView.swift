import SwiftUI

struct MainView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSettings = false
    @State private var hoverState = (sidebar: false, canvas: false)
    
    var body: some View {
        HSplitView {
            // Vänster panel (konversationer)
            ConversationListView(
                conversations: $appState.conversations,
                currentConversation: $appState.currentConversation
            )
            .frame(minWidth: 220, idealWidth: 260, maxWidth: 300)
            .background(VisualEffectView(material: .sidebar, blendingMode: .behindWindow))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        hoverState.sidebar ? Color.primary.opacity(0.1) : Color.clear,
                        lineWidth: 1
                    )
                    .animation(.easeOut(duration: 0.3),
                alignment: .trailing
            )
            .onHover { hovering in
                hoverState.sidebar = hovering
            }
            
            // Mittenpanel (chatt)
            if let conversation = appState.currentConversation {
                ChatView(conversation: conversation)
                    .frame(minWidth: 400, idealWidth: 500)
            } else {
                EmptyStateView()
            }
            
            // Höger panel (minnescanvas)
            MemoryCanvasView()
                .frame(minWidth: 280, idealWidth: 320, maxWidth: 360)
                .background(VisualEffectView(material: .underWindowBackground, blendingMode: .behindWindow))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            hoverState.canvas ? Color.primary.opacity(0.1) : Color.clear,
                            lineWidth: 1
                        )
                        .animation(.easeOut(duration: 0.3),
                    alignment: .leading
                )
                .onHover { hovering in
                    hoverState.canvas = hovering
                }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                IconButton("gearshape", action: { showSettings.toggle() })
                    .popover(isPresented: $showSettings) {
                        SettingsView()
                            .frame(width: 480, height: 520)
                    }
            }
        }
    }
}