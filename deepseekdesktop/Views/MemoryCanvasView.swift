import SwiftUI

struct MemoryCanvasView: View {
    @State private var layers = [
        MemoryLayer(name: "Korttidsminne", color: .blue),
        MemoryLayer(name: "Mellannminne", color: .purple),
        MemoryLayer(name: "Långtidsminne", color: .teal)
    ]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Minne")
                .font(.system(.title, design: .serif))
                .padding(.horizontal)
                .padding(.top)
            
            Divider()
                .padding(.vertical, 8)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ForEach(layers) { layer in
                        MemoryLayerView(layer: layer)
                            .transition(.opacity.combined(with: .move(edge: .trailing)))
                    }
                }
                .padding()
            }
            
            Spacer()
            
            HStack {
                Spacer()
                IconButton("plus", action: addLayer)
                    .padding()
            }
        }
    }
    
    private func addLayer() {
        withAnimation(.spring()) {
            layers.append(
                MemoryLayer(
                    name: "Nytt lager \(layers.count + 1)",
                    color: [.orange, .pink, .mint].randomElement()!
                )
            )
        }
    }
}

struct MemoryLayer: Identifiable {
    let id = UUID()
    let name: String
    let color: Color
}

struct MemoryLayerView: View {
    let layer: MemoryLayer
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Circle()
                    .fill(layer.color.opacity(0.7))
                    .frame(width: 12, height: 12)
                
                Text(layer.name)
                    .font(.system(.headline, design: .serif))
                
                Spacer()
                
                Image(systemName: "chevron.down")
                    .rotationEffect(isExpanded ? .degrees(180) : .zero)
            }
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation {
                    isExpanded.toggle()
                }
            }
            
            if isExpanded {
                Text("Innehållsförteckning kommer här...")
                    .font(.system(.caption, design: .serif))
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
                    .transition(.opacity)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.primary.opacity(0.03))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.primary.opacity(0.05), lineWidth: 1)
        )
    }
}