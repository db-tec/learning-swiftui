// exemplo: Solução: tela de apresentação
import SwiftUI

struct ApresentacaoView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "airplane")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text("Olá, eu sou a Ana!")
                .font(.largeTitle)
                .bold()

            Text("Estou aprendendo SwiftUI")
                .foregroundStyle(.secondary)

            Text("Meta: publicar meu app")
                .font(.footnote)
        }
        .padding()
    }
}

#Preview {
    ApresentacaoView()
}
