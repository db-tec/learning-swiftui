// exemplo: A ordem dos modificadores
import SwiftUI

struct OrdemModificadoresView: View {
    var body: some View {
        VStack(spacing: 40) {
            VStack {
                Text("Fundo com espaço")
                    .padding(24)          // 1º cria o espaço
                    .background(.yellow)  // 2º pinta tudo, inclusive o espaço
                Text("padding → background").font(.caption)
            }

            VStack {
                Text("Fundo colado")
                    .background(.yellow)  // 1º pinta só o texto
                    .padding(24)          // 2º cria espaço sem cor em volta
                Text("background → padding").font(.caption)
            }
        }
        .font(.title2)
    }
}

#Preview {
    OrdemModificadoresView()
}
