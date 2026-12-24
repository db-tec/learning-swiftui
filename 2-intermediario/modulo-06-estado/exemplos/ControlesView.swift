// exemplo: Controles que alteram o estado
import SwiftUI

struct ControlesView: View {
    @State private var nome = "Ana"
    @State private var notificacoes = true
    @State private var volume = 0.6
    @State private var quantidade = 2
    @State private var tamanho = "M"

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            // O $ entrega o acesso de leitura E escrita ao controle.
            TextField("Seu nome", text: $nome)
                .textFieldStyle(.roundedBorder)

            Toggle("Receber notificações", isOn: $notificacoes)

            Text("Volume: \(Int(volume * 100))%")
            Slider(value: $volume)

            Stepper("Quantidade: \(quantidade)", value: $quantidade, in: 1...10)

            Picker("Tamanho", selection: $tamanho) {
                ForEach(["P", "M", "G"], id: \.self) { Text($0) }
            }
            .pickerStyle(.segmented)

            Divider()
            Text("Resumo: \(nome), \(quantidade) peça(s), tamanho \(tamanho)")
                .bold()
        }
        .padding()
    }
}

#Preview {
    ControlesView()
}
