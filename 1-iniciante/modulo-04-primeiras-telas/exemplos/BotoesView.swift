// exemplo: Botões
import SwiftUI

struct BotoesView: View {
    @State private var mensagem = "Toque em um botão"

    var body: some View {
        VStack(spacing: 20) {
            Text(mensagem).font(.headline)

            Button("Simples") {
                mensagem = "Você tocou em Simples"
            }

            Button("Destaque") {
                mensagem = "Você tocou em Destaque"
            }
            .buttonStyle(.borderedProminent)

            Button("Favoritar", systemImage: "heart") {
                mensagem = "Adicionado aos favoritos"
            }
            .buttonStyle(.bordered)
            .tint(.pink)

            Button("Apagar", role: .destructive) {
                mensagem = "Apagado"
            }
            .buttonStyle(.bordered)

            Button("Desativado") { }
                .buttonStyle(.borderedProminent)
                .disabled(true)
        }
        .controlSize(.large)
    }
}

#Preview {
    BotoesView()
}
