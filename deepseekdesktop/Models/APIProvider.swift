import Foundation

enum APIProvider: String, CaseIterable {
    case deepSeek = "DeepSeek"
    case openAI = "OpenAI"
    case anthropic = "Anthropic"
    case google = "Google Gemini"
    case azure = "Azure OpenAI"
    case local = "Local Model"
    
    var displayName: String {
        self.rawValue
    }
    
    var baseURL: String {
        switch self {
        case .deepSeek: return "https://api.deepseek.com/v1"
        case .openAI: return "https://api.openai.com/v1"
        case .anthropic: return "https://api.anthropic.com/v1"
        case .google: return "https://generativelanguage.googleapis.com/v1"
        case .azure: return "https://YOUR_RESOURCE_NAME.openai.azure.com"
        case .local: return "http://0.0.0.0:11434/v1"
        }
    }
    
    var verificationEndpoint: String {
        switch self {
        case .deepSeek, .openAI, .azure: return "/models"
        case .anthropic: return "/messages"
        case .google: return "/models"
        case .local: return "/models"
        }
    }
}