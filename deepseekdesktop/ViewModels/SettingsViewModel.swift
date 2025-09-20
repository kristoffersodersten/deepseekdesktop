import Foundation
import Combine

class SettingsViewModel: ObservableObject {
    enum VerificationStatus {
        case unverified, verifying, success, failure
    }
    
    // Inställningar
    @Published var selectedProvider: APIProvider = .deepSeek {
        didSet { saveSettings() }
    }
    
    @Published var apiKey: String = "" {
        didSet { saveSettings() }
    }
    
    @Published var proxyURL: String = "http://0.0.0.0:11434" {
        didSet { saveSettings() }
    }
    
    @Published var selectedModel: String = "deepseek-chat" {
        didSet { saveSettings() }
    }
    
    // Status
    @Published var verificationStatus: VerificationStatus = .unverified
    @Published var verificationMessage: String = ""
    @Published var proxyStatus: VerificationStatus = .unverified
    @Published var proxyStatusMessage: String = ""
    @Published var availableModels: [String] = []
    @Published var isLoadingModels = false
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadSettings()
    }
    
    func loadSettings() {
        if let providerString = UserDefaults.standard.string(forKey: "selectedProvider"),
           let provider = APIProvider(rawValue: providerString) {
            selectedProvider = provider
        } else {
            selectedProvider = .deepSeek
        }
        
        apiKey = UserDefaults.standard.string(forKey: "apiKey") ?? ""
        proxyURL = UserDefaults.standard.string(forKey: "proxyURL") ?? "http://0.0.0.0:11434"
        selectedModel = UserDefaults.standard.string(forKey: "selectedModel") ?? "deepseek-chat"
        loadAvailableModels()
    }
    
    func saveSettings() {
        UserDefaults.standard.set(selectedProvider.rawValue, forKey: "selectedProvider")
        UserDefaults.standard.set(apiKey, forKey: "apiKey")
        UserDefaults.standard.set(proxyURL, forKey: "proxyURL")
        UserDefaults.standard.set(selectedModel, forKey: "selectedModel")
    }
    
    func verifyAPIKey() {
        verificationStatus = .verifying
        verificationMessage = ""
        
        APIManager.shared.verifyAPIKey(
            provider: selectedProvider,
            apiKey: apiKey,
            proxyURL: proxyURL
        ) { [weak self] success, message in
            DispatchQueue.main.async {
                self?.verificationStatus = success ? .success : .failure
                self?.verificationMessage = message
                if success {
                    self?.loadAvailableModels()
                }
            }
        }
    }
    
    func testProxyConnection() {
        proxyStatus = .verifying
        proxyStatusMessage = "Testing connection..."
        
        APIManager.shared.testProxyConnection(proxyURL: proxyURL) { [weak self] success, message in
            DispatchQueue.main.async {
                self?.proxyStatus = success ? .success : .failure
                self?.proxyStatusMessage = message
            }
        }
    }
    
    func loadAvailableModels() {
        isLoadingModels = true
        
        APIManager.shared.fetchAvailableModels(
            provider: selectedProvider,
            apiKey: apiKey,
            proxyURL: proxyURL
        ) { [weak self] models in
            DispatchQueue.main.async {
                self?.availableModels = models
                self?.isLoadingModels = false
                
                if !models.contains(self?.selectedModel ?? "") && !models.isEmpty {
                    self?.selectedModel = models.first!
                }
            }
        }
    }
}