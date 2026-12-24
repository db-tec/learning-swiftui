// exemplo: Abas com TabView
import SwiftUI

struct AbasView: View {
    var body: some View {
        TabView {
            Tab("Início", systemImage: "house") {
                Text("Tela inicial").font(.title)
            }
            Tab("Pedidos", systemImage: "bag") {
                Text("Seus pedidos").font(.title)
            }
            .badge(3)
            Tab("Perfil", systemImage: "person") {
                Text("Seu perfil").font(.title)
            }
        }
    }
}

#Preview {
    AbasView()
}
