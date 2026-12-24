// exemplo: Pai e filho com @Binding
import SwiftUI

// O filho não é dono do valor: ele recebe uma ligação (@Binding).
struct Interruptor: View {
    @Binding var ligado: Bool

    var body: some View {
        Button(ligado ? "Apagar" : "Acender") {
            ligado.toggle()
        }
        .buttonStyle(.borderedProminent)
    }
}

// O pai é o dono do valor (@State).
struct LampadaView: View {
    @State private var acesa: Bool

    init(acesa: Bool = false) {
        _acesa = State(initialValue: acesa)
    }

    var body: some View {
        VStack(spacing: 40) {
            Image(systemName: acesa ? "lightbulb.fill" : "lightbulb")
                .font(.system(size: 120))
                .foregroundStyle(acesa ? .yellow : .gray)

            Interruptor(ligado: $acesa)
        }
    }
}

// captura: LampadaView-acesa | LampadaView(acesa: true)
#Preview {
    LampadaView()
}
