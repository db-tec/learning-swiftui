// exemplo: Desenho: anel de progresso
import SwiftUI

struct AnelView: View {
    let progresso: Double // de 0 a 1

    var body: some View {
        ZStack {
            Circle().stroke(.green.opacity(0.2), lineWidth: 24)
            Circle()
                .trim(from: 0, to: progresso)
                .stroke(.green, style: StrokeStyle(lineWidth: 24, lineCap: .round))
                .rotationEffect(.degrees(-90)) // começa no topo
            Text(progresso, format: .percent.precision(.fractionLength(0)))
                .font(.largeTitle).bold()
        }
        .frame(width: 220, height: 220)
    }
}

// captura: AnelView | AnelView(progresso: 0.7)
#Preview {
    AnelView(progresso: 0.7)
}
