import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        VStack {
            Image(systemName: "sparkles")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
                .padding()
            
            Text("Ingen aktiv konversation")
                .font(.system(.title2, design: .serif))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}