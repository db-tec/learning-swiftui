// exemplo: Animação com withAnimation
import SwiftUI

struct AnimacaoView: View {
    @State private var aberto: Bool

    init(aberto: Bool = false) {
        _aberto = State(initialValue: aberto)
    }

    var body: some View {
        VStack(spacing: 32) {
            RoundedRectangle(cornerRadius: aberto ? 100 : 24)
                .fill(aberto ? Color.orange.gradient : Color.blue.gradient)
                .frame(width: aberto ? 200 : 120, height: aberto ? 200 : 120)
                .rotationEffect(.degrees(aberto ? 180 : 0))

            if aberto {
                Text("Surpresa!")
                    .font(.title)
                    .transition(.scale.combined(with: .opacity))
            }

            Button(aberto ? "Fechar" : "Abrir") {
                // Tudo que mudar aqui dentro será animado.
                withAnimation(.bouncy) { aberto.toggle() }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

// captura: AnimacaoView-aberto | AnimacaoView(aberto: true)
#Preview {
    AnimacaoView()
}
