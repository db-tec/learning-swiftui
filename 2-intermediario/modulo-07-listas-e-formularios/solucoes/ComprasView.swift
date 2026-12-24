// exemplo: Solução: lista de compras
import SwiftUI

struct ItemDeCompra: Identifiable {
    let id = UUID()
    var nome: String
    var quantidade = 1
    var comprado = false
}

struct ComprasView: View {
    @State private var itens = [
        ItemDeCompra(nome: "Arroz", quantidade: 2),
        ItemDeCompra(nome: "Café", comprado: true),
        ItemDeCompra(nome: "Banana", quantidade: 6),
    ]

    private var faltam: Int { itens.filter { !$0.comprado }.count }

    var body: some View {
        NavigationStack {
            List {
                Section("Faltam \(faltam) de \(itens.count)") {
                    ForEach($itens) { $item in
                        HStack {
                            Button {
                                item.comprado.toggle()
                            } label: {
                                Image(systemName: item.comprado ? "checkmark.circle.fill" : "circle")
                            }
                            .buttonStyle(.plain)
                            .foregroundStyle(.green)

                            Stepper("\(item.nome) × \(item.quantidade)", value: $item.quantidade, in: 1...99)
                                .strikethrough(item.comprado)
                        }
                    }
                    .onDelete { itens.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("Compras")
        }
    }
}

#Preview {
    ComprasView()
}
