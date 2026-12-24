// exemplo: Preferências com @AppStorage
import SwiftUI

struct PreferenciasView: View {
    // O texto entre parênteses é a chave usada para guardar o valor.
    @AppStorage("lab.nome") private var nome = "Visitante"
    @AppStorage("lab.tamanhoTexto") private var tamanho = 20.0
    @AppStorage("lab.modoLeitura") private var modoLeitura = true

    var body: some View {
        Form {
            Section("Preferências") {
                TextField("Nome", text: $nome)
                Toggle("Modo leitura", isOn: $modoLeitura)
                Slider(value: $tamanho, in: 14...34) { Text("Tamanho do texto") }
            }
            Section("Resultado") {
                Text("Boa leitura, \(nome)!")
                    .font(.system(size: tamanho, design: modoLeitura ? .serif : .default))
            }
        }
    }
}

#Preview {
    PreferenciasView()
}
