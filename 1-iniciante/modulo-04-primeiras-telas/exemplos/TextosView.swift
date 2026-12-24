// exemplo: Textos e estilos
import SwiftUI

struct TextosView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Título grande").font(.largeTitle)
            Text("Título em negrito").font(.title2).bold()
            Text("Texto comum do app")
            Text("Texto secundário").foregroundStyle(.secondary)
            Text("Colorido e itálico").italic().foregroundStyle(.purple)
            Text("Aceita **negrito** e *itálico* com Markdown")
            Text(1234.5, format: .currency(code: "BRL"))
            Text("Um texto longo quebra a linha sozinho, mas você pode limitar a quantidade de linhas exibidas na tela.")
                .lineLimit(1)
        }
        .padding()
    }
}

#Preview {
    TextosView()
}
