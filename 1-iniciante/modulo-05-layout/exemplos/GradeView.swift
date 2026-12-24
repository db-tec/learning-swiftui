// exemplo: Grade com rolagem
import SwiftUI

struct GradeView: View {
    // adaptive: coloca quantas colunas couberem, com no mínimo 100 pontos.
    private let colunas = [GridItem(.adaptive(minimum: 100), spacing: 12)]
    private let cores: [Color] = [.red, .orange, .yellow, .green, .teal, .blue, .indigo, .purple, .pink]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: colunas, spacing: 12) {
                ForEach(0..<30, id: \.self) { indice in
                    Text("\(indice + 1)")
                        .font(.title2).bold()
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 100)
                        .background(cores[indice % cores.count].gradient, in: .rect(cornerRadius: 16))
                }
            }
            .padding()
        }
    }
}

#Preview {
    GradeView()
}
