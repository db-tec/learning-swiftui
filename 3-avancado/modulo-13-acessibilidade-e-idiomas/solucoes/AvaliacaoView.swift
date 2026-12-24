// exemplo: Solução: estrelas acessíveis
import SwiftUI

struct AvaliacaoView: View {
    @State private var nota = 3

    var body: some View {
        HStack {
            ForEach(1...5, id: \.self) { estrela in
                Image(systemName: estrela <= nota ? "star.fill" : "star")
                    .foregroundStyle(.orange)
                    .onTapGesture { nota = estrela }
            }
        }
        .font(.largeTitle)
        // Para o VoiceOver, vira um único controle ajustável.
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Avaliação")
        .accessibilityValue("\(nota) de 5 estrelas")
        .accessibilityAdjustableAction { direcao in
            switch direcao {
            case .increment: nota = min(nota + 1, 5)
            case .decrement: nota = max(nota - 1, 1)
            @unknown default: break
            }
        }
    }
}

#Preview {
    AvaliacaoView()
}
