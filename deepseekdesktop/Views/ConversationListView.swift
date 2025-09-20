import SwiftUI

struct ConversationListView: View {
    @Binding var conversations: [Conversation]
    @Binding var currentConversation: Conversation?
    
    var body: some View {
        List(selection: $currentConversation) {
            ForEach($conversations) { $conversation in
                Text(conversation.title)
                    .tag(conversation)
                    .contextMenu {
                        Button("Ta bort") {
                            if let index = conversations.firstIndex(where: { $0.id == conversation.id }) {
                                conversations.remove(at: index)
                                if currentConversation?.id == conversation.id {
                                    currentConversation = conversations.first
                                }
                            }
                        }
                    }
            }
        }
        .listStyle(.sidebar)
        .toolbar {
            Button(action: createNewConversation) {
                Image(systemName: "plus")
            }
        }
    }
    
    private func createNewConversation() {
        let newConversation = Conversation(title: "Ny konversation (conversations.count + 1)")
        conversations.append(newConversation)
        currentConversation = newConversation
    }
}