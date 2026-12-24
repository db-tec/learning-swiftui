// exemplo: App em mais de um idioma
import SwiftUI

struct IdiomasView: View {
    private let data = Date(timeIntervalSince1970: 1_798_200_000)

    var body: some View {
        VStack(spacing: 16) {
            // O SwiftUI procura estes textos no arquivo Localizable.xcstrings.
            Text("Bem-vindo").font(.largeTitle).bold()
            Text("Escolha um produto")

            // Datas e valores seguem a região do usuário.
            Text(data, format: .dateTime.day().month(.wide).year())
            Text(1999.9, format: .currency(code: "BRL"))
        }
    }
}

// captura: IdiomasView-pt | IdiomasView().environment(\.locale, Locale(identifier: "pt-BR"))
// captura: IdiomasView-en | IdiomasView().environment(\.locale, Locale(identifier: "en"))
#Preview("Inglês") {
    IdiomasView().environment(\.locale, Locale(identifier: "en"))
}
