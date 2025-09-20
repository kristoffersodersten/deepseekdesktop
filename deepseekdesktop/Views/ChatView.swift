import SwiftUI

struct ChatView: View {
    @ObservedObject var conversation: Conversation
    @State private var newMessage = ""
    @StateObject private var viewModel = ChatViewModel()
    
    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 12) {
                        ForEach(conversation.messages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: conversation.messages.last?.id) { _ in
                    scrollToBottom(proxy: proxy)
                }
                .onAppear {
                    scrollToBottom(proxy: proxy)
                }
            }
            
            HStack {
                TextField("Skriv ditt meddelande...", text: $newMessage)
                    .textFieldStyle(.roundedBorder)
                
                Button("Skicka") {
                    sendMessage()
                }
                .disabled(newMessage.isEmpty)
            }
            .padding()
        }
    }
    
    private func sendMessage() {
        let userMessage = Message(role: .user, content: newMessage)
        conversation.messages.append(userMessage)
        
        Task {
            await viewModel.sendMessage(newMessage, conversation: conversation)
        }
        
        newMessage = ""
    }
    
    private func scrollToBottom(proxy: ScrollViewProxy) {
        if let lastMessage = conversation.messages.last {
            proxy.scrollTo(lastMessage.id, anchor: .bottom)
        }
    }
}

struct MessageBubble: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.role == .user {
                Spacer()
            }
            
            Text(message.content)
                .padding(10)
                .background(message.role == .user ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(message.role == .user ? .white : .primary)
                .cornerRadius(12)
            
            if message.role == .assistant {
                Spacer()
            }
        }
    }
}