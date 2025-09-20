import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity = 0.3
    
    var body: some View {
        ZStack {
            VisualEffectView(material: .hudWindow, blendingMode: .behindWindow)
                .ignoresSafeArea()
            
            VStack {
                Image(systemName: "brain.head.profile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.5)) {
                            opacity = 1.0
                        }
                    }
                
                Text("DeepSeek")
                    .font(.system(size: 36, weight: .thin, design: .serif))
                    .foregroundColor(.primary)
                    .padding(.top, 20)
                    .opacity(opacity)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    isActive = true
                }
            }
        }
        .fullScreenCover(isPresented: $isActive) {
            // Din huvudsida kommer här
        }
    }
}