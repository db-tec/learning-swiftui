// exemplo: Solução: placar do jogo
import SwiftUI

@Observable
final class PlacarStore {
    private(set) var casa = 0
    private(set) var visitante = 0

    var situacao: String {
        if casa == visitante { return "Empate" }
        return casa > visitante ? "Casa vencendo" : "Visitante vencendo"
    }

    func golDaCasa() { casa += 1 }
    func golDoVisitante() { visitante += 1 }
    func reiniciar() {
        casa = 0
        visitante = 0
    }
}

struct PlacarView: View {
    @State private var placar = PlacarStore()

    var body: some View {
        VStack(spacing: 32) {
            Text(placar.situacao).font(.title2)
            Text("\(placar.casa) × \(placar.visitante)")
                .font(.system(size: 80, weight: .bold))
            HStack {
                Button("Gol da casa", action: placar.golDaCasa)
                Button("Gol do visitante", action: placar.golDoVisitante)
            }
            .buttonStyle(.borderedProminent)
            Button("Reiniciar", role: .destructive, action: placar.reiniciar)
        }
    }
}

#Preview {
    PlacarView()
}
