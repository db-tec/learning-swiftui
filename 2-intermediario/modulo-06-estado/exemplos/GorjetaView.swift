// exemplo: Calculadora de gorjeta
import SwiftUI

struct GorjetaView: View {
    @State private var conta = 120.0
    @State private var porcentagem = 10
    @State private var pessoas = 2

    // Não precisa de @State: é calculado a partir dos outros valores.
    private var porPessoa: Double {
        conta * (1 + Double(porcentagem) / 100) / Double(pessoas)
    }

    var body: some View {
        Form {
            Section("Conta") {
                TextField("Valor", value: $conta, format: .currency(code: "BRL"))
                    .keyboardType(.decimalPad)
                Stepper("\(pessoas) pessoa(s)", value: $pessoas, in: 1...20)
            }

            Section("Gorjeta") {
                Picker("Gorjeta", selection: $porcentagem) {
                    ForEach([0, 10, 12, 15], id: \.self) { Text("\($0)%") }
                }
                .pickerStyle(.segmented)
            }

            Section("Cada um paga") {
                Text(porPessoa, format: .currency(code: "BRL"))
                    .font(.largeTitle).bold()
            }
        }
    }
}

#Preview {
    GorjetaView()
}
