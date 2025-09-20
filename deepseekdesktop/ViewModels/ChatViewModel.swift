import Foundation

class ChatViewModel: ObservableObject {
    func sendMessage(_ text: String, conversation: Conversation) async {
        do {
            let response = try await DeepSeekAPI.shared.sendMessage(text)
            
            DispatchQueue.main.async {
                conversation.messages.append(
                    Message(role: .assistant, content: response)
                )
            }
        } catch {
            DispatchQueue.main.async {
                conversation.messages.append(
                    Message(role: .assistant, content: "⚠️ Fel: \(error.localizedDescription)")
                )
            }
        }
    }
}