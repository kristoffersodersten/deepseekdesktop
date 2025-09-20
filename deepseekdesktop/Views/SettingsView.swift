import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @State private var showingVerifier = false
    
    var body: some View {
        Form {
            // Leverantörssektion
            Section(header: Text("AI Provider")) {
                Picker("Select Provider", selection: $viewModel.selectedProvider) {
                    ForEach(APIProvider.allCases, id: \.self) { provider in
                        Text(provider.displayName).tag(provider)
                    }
                }
                .pickerStyle(.menu)
            }
            
            // API-nyckelsektion
            Section(header: Text("API Key")) {
                SecureField("Enter API Key", text: $viewModel.apiKey)
                
                HStack {
                    Button("Verify Key") {
                        showingVerifier = true
                    }
                    .sheet(isPresented: $showingVerifier) {
                        APIKeyVerifierView(viewModel: viewModel)
                    }
                    
                    Spacer()
                    
                    if viewModel.verificationStatus != .unverified {
                        StatusIndicator(status: viewModel.verificationStatus)
                    }
                }
            }
            
            // Proxyinställningar
            Section(header: Text("Proxy Settings")) {
                TextField("Proxy URL (e.g. http://0.0.0.0:11434)", text: $viewModel.proxyURL)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                
                Button("Test Proxy Connection") {
                    viewModel.testProxyConnection()
                }
                
                if viewModel.proxyStatus != .unverified {
                    HStack {
                        StatusIndicator(status: viewModel.proxyStatus)
                        Text(viewModel.proxyStatusMessage)
                    }
                }
            }
            
            // Modellväljare
            Section(header: Text("Model Selection")) {
                Picker("Select Model", selection: $viewModel.selectedModel) {
                    ForEach(viewModel.availableModels, id: \.self) { model in
                        Text(model).tag(model)
                    }
                }
                .disabled(viewModel.isLoadingModels)
                
                if viewModel.isLoadingModels {
                    ProgressView()
                        .padding(.leading, 5)
                }
            }
        }
        .padding()
        .frame(width: 500, height: 450)
        .onAppear {
            viewModel.loadSettings()
        }
    }
}

struct StatusIndicator: View {
    let status: SettingsViewModel.VerificationStatus
    
    var body: some View {
        Group {
            switch status {
            case .unverified:
                EmptyView()
            case .verifying:
                ProgressView()
                    .scaleEffect(0.5)
            case .success:
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            case .failure:
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.red)
            }
        }
        .frame(width: 20, height: 20)
    }
}