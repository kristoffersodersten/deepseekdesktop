import Foundation

class DeepSeekAPI {
    static let shared = DeepSeekAPI()
    private let baseURL = "https://api.deepseek.com/v1/chat/completions"
    
    func sendMessage(_ message: String) async throws -> String {
        guard let apiKey = Config.apiKey else {
            throw APIError.missingAPIKey
        }
        
        var request = URLRequest(url: URL(string: baseURL)!)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        
        let requestBody: [String: Any] = [
            "model": "deepseek-chat",
            "messages": [["role": "user", "content": message]],
            "temperature": 0.7
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let choices = json["choices"] as? [[String: Any]],
              let message = choices.first?["message"] as? [String: String],
              let content = message["content"] else {
            throw APIError.decodingError
        }
        
        return content
    }
}

enum APIError: Error, LocalizedError {
    case missingAPIKey
    case invalidResponse
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .missingAPIKey: return "API-nyckel saknas"
        case .invalidResponse: return "Ogiltigt API-svar"
        case .decodingError: return "Kunde inte tolka API-svar"
        }
    }
}