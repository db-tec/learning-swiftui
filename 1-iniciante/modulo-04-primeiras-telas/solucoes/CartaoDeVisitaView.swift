// exemplo: Solução: cartão de visita
import SwiftUI

struct LinhaDeContato: View {
    let icone: String
    let texto: String

    var body: some View {
        Label(texto, systemImage: icone)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.white, in: .rect(cornerRadius: 12))
            .foregroundStyle(.teal)
    }
}

struct CartaoDeVisitaView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 110))
            Text("Ana Souza").font(.largeTitle).bold()
            Text("DESENVOLVEDORA iOS").font(.subheadline)

            LinhaDeContato(icone: "phone.fill", texto: "(11) 5555-0100")
            LinhaDeContato(icone: "envelope.fill", texto: "ana@exemplo.com")
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.teal)
    }
}

#Preview {
    CartaoDeVisitaView()
}
