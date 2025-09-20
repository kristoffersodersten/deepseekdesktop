import Foundation

class APIManager {
    static let shared = APIManager()
    
    struct APIResponse<T: Decodable>: Decodable {
        let data: T?
        let models: [Model]?
        let message: String?
        
        struct Model: Decodable {
            let id: String
        }
    }
    
    // Verifiera API-nyckel
    func verifyAPIKey(provider: APIProvider, apiKey: String, proxyURL: String, completion: @escaping (Bool, String) -> Void) {
        let urlString: String
        if provider == .local {
            urlString = "\(proxyURL)\(provider.verificationEndpoint)"
        } else {
            urlString = "\(provider.baseURL)\(provider.verificationEndpoint)"
        }
        
        guard let url = URL(string: urlString) else {
            completion(false, "Invalid URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        if provider != .local {
            request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        }
        
        if provider == .anthropic {
            request.addValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        }
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(false, "Connection error: \(error.localizedDescription)")
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(false, "Invalid server response")
                return
            }
            
            if (200...299).contains(httpResponse.statusCode) {
                completion(true, "Verification successful")
            } else {
                let message = self.errorMessage(for: httpResponse.statusCode, provider: provider)
                completion(false, "Error \(httpResponse.statusCode): \(message)")
            }
        }.resume()
    }
    
    // Testa proxyanslutning
    func testProxyConnection(proxyURL: String, completion: @escaping (Bool, String) -> Void) {
        guard let url = URL(string: "\(proxyURL)/health") else {
            completion(false, "Invalid proxy URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 5.0
        
        URLSession.shared.dataTask(with: request) { _, response, error in
            if let error = error {
                completion(false, "Connection failed: \(error.localizedDescription)")
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(false, "Invalid proxy response")
                return
            }
            
            if (200...299).contains(httpResponse.statusCode) {
                completion(true, "Proxy connection successful")
            } else {
                completion(false, "Proxy returned status \(httpResponse.statusCode)")
            }
        }.resume()
    }
    
    // Hämta tillgängliga modeller
    func fetchAvailableModels(provider: APIProvider, apiKey: String, proxyURL: String, completion: @escaping ([String]) -> Void) {
        let urlString: String
        if provider == .local {
            urlString = "\(proxyURL)/api/tags"
        } else {
            urlString = "\(provider.baseURL)/models"
        }
        
        guard let url = URL(string: urlString) else {
            completion([])
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        if provider != .local {
            request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        }
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                  let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                completion([])
                return
            }
            
            do {
                if provider == .local {
                    let response = try JSONDecoder().decode(LocalModelsResponse.self, from: data)
                    completion(response.models.map { $0.name })
                } else {
                    let response = try JSONDecoder().decode(ModelsResponse.self, from: data)
                    completion(response.data.map { $0.id })
                }
            } catch {
                completion([])
            }
        }.resume()
    }
    
    private func errorMessage(for statusCode: Int, provider: APIProvider) -> String {
        switch statusCode {
        case 401: return "Invalid API key"
        case 403: return "Access forbidden"
        case 404: return "Endpoint not found"
        case 429: return "Rate limit exceeded"
        case 500...599: return "Server error"
        default: return "Unknown error"
        }
    }
    
    private struct ModelsResponse: Decodable {
        let data: [Model]
        
        struct Model: Decodable {
            let id: String
        }
    }
    
    private struct LocalModelsResponse: Decodable {
        let models: [LocalModel]
        
        struct LocalModel: Decodable {
            let name: String
        }
    }
}