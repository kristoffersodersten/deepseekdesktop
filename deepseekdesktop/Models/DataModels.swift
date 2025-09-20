import Foundation

struct Conversation: Identifiable, Equatable, ObservableObject {
    let id = UUID()
    var title: String
    @Published var messages: [Message]
    
    init(title: String, messages: [Message] = []) {
        self.title = title
        self.messages = messages
    }
}

struct Message: Identifiable, Equatable {
    let id = UUID()
    let role: Role
    let content: String
    let timestamp = Date()
    
    enum Role: String {
        case system
        case user
        case assistant
    }
}