import SwiftUI

@main
struct DeepSeekApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(appState)
                .frame(minWidth: 1000, minHeight: 700)
        }
        .windowStyle(.hiddenTitleBar)
    }
}

class AppState: ObservableObject {
    @Published var currentConversation: Conversation?
    @Published var conversations: [Conversation] = []
    
    init() {
        conversations = [
            Conversation(title: "Välkommen!", messages: [
                Message(role: .assistant, content: "Hej! Hur kan jag hjälpa dig idag?")
            ])
        ]
        currentConversation = conversations.first
    }
}