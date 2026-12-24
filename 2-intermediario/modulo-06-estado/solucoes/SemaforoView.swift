// exemplo: Solução: semáforo
import SwiftUI

enum LuzDoSemaforo: CaseIterable {
    case vermelho, amarelo, verde

    var cor: Color {
        switch self {
        case .vermelho: .red
        case .amarelo: .yellow
        case .verde: .green
        }
    }

    var proxima: LuzDoSemaforo {
        switch self {
        case .vermelho: .verde
        case .verde: .amarelo
        case .amarelo: .vermelho
        }
    }
}

struct SemaforoView: View {
    @State private var atual = LuzDoSemaforo.vermelho

    var body: some View {
        VStack(spacing: 32) {
            VStack(spacing: 16) {
                ForEach(LuzDoSemaforo.allCases, id: \.self) { luz in
                    Circle()
                        .fill(luz.cor)
                        .opacity(luz == atual ? 1 : 0.2)
                        .frame(width: 100, height: 100)
                }
            }
            .padding(24)
            .background(.black, in: .rect(cornerRadius: 32))

            Button("Próxima luz") { atual = atual.proxima }
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    SemaforoView()
}
