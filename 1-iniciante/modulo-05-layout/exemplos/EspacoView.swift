// exemplo: Spacer, padding e frame
import SwiftUI

struct EspacoView: View {
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Esquerda")
                Spacer() // empurra os vizinhos para as pontas
                Text("Direita")
            }
            .padding()
            .background(.blue.opacity(0.15))

            Text("Largura toda")
                .frame(maxWidth: .infinity)
                .padding()
                .background(.green.opacity(0.2))

            Text("Largura toda, alinhado à esquerda")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.orange.opacity(0.2))

            Text("200 × 80")
                .frame(width: 200, height: 80)
                .background(.purple.opacity(0.2))

            Spacer() // empurra tudo para cima

            Text("Rodapé").foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    EspacoView()
}
