// exemplo: Minha primeira tela
import SwiftUI

struct PrimeiraTelaView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "swift")
                .font(.system(size: 80))
                .foregroundStyle(.orange)

            Text("Olá, SwiftUI!")
                .font(.largeTitle)
                .bold()

            Text("Meu primeiro app")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    PrimeiraTelaView()
}
