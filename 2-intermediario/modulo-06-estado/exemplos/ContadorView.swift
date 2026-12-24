// exemplo: Contador com @State
import SwiftUI

struct ContadorView: View {
    @State private var total: Int

    init(total: Int = 0) {
        _total = State(initialValue: total)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("\(total)")
                .font(.system(size: 90, weight: .bold))
                .foregroundStyle(total < 0 ? .red : .primary)

            HStack(spacing: 16) {
                Button("Menos", systemImage: "minus") { total -= 1 }
                Button("Mais", systemImage: "plus") { total += 1 }
            }
            .buttonStyle(.borderedProminent)

            Button("Zerar") { total = 0 }
                .disabled(total == 0)
        }
    }
}

// captura: ContadorView-depois | ContadorView(total: 7)
#Preview {
    ContadorView()
}
