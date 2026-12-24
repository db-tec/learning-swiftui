// exemplo: Tela acessível
import SwiftUI

struct AcessivelView: View {
    @Environment(\.dynamicTypeSize) private var tamanhoDoTexto
    @State private var favorito = false

    var body: some View {
        // Com letra muito grande, troca a linha por uma coluna.
        let layout = tamanhoDoTexto.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 12))
            : AnyLayout(HStackLayout(spacing: 12))

        layout {
            Image(systemName: "cup.and.saucer.fill")
                .font(.largeTitle)
                .foregroundStyle(.brown)
                .accessibilityHidden(true) // decoração: o VoiceOver pula

            VStack(alignment: .leading) {
                Text("Café coado").font(.headline)
                Text("Pronto em 5 minutos").foregroundStyle(.secondary)
            }
            // Lido de uma vez só: "Café coado, Pronto em 5 minutos".
            .accessibilityElement(children: .combine)

            Button {
                favorito.toggle()
            } label: {
                Image(systemName: favorito ? "heart.fill" : "heart")
                    .font(.title2)
                    .frame(minWidth: 44, minHeight: 44) // área de toque
            }
            // Sem isto, o VoiceOver não explica para que serve o ícone.
            .accessibilityLabel(favorito ? "Remover dos favoritos" : "Favoritar")
        }
        .padding()
        .background(.brown.opacity(0.12), in: .rect(cornerRadius: 20))
        .padding()
    }
}

// captura: AcessivelView-letra-grande | AcessivelView().dynamicTypeSize(.accessibility3)
// captura: AcessivelView-escuro | AcessivelView().preferredColorScheme(.dark)
#Preview("Normal") {
    AcessivelView()
}

#Preview("Letra grande") {
    AcessivelView().dynamicTypeSize(.accessibility3)
}
