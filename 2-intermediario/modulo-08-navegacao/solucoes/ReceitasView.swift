// exemplo: Solução: app de receitas
import SwiftUI

struct Receita: Identifiable, Hashable {
    let id: Int
    let nome: String
    let minutos: Int
    let passos: [String]

    static let exemplos = [
        Receita(id: 1, nome: "Pão de queijo", minutos: 40, passos: ["Escalde o polvilho", "Junte ovos e queijo", "Faça bolinhas", "Asse por 25 minutos"]),
        Receita(id: 2, nome: "Vitamina de banana", minutos: 5, passos: ["Corte a banana", "Bata com leite"]),
    ]
}

struct ReceitasView: View {
    @State private var mostrandoSobre = false

    var body: some View {
        TabView {
            Tab("Receitas", systemImage: "fork.knife") {
                NavigationStack {
                    List(Receita.exemplos) { receita in
                        NavigationLink(value: receita) {
                            LabeledContent(receita.nome, value: "\(receita.minutos) min")
                        }
                    }
                    .navigationTitle("Receitas")
                    .navigationDestination(for: Receita.self) { receita in
                        List(Array(receita.passos.enumerated()), id: \.offset) { indice, passo in
                            Label(passo, systemImage: "\(indice + 1).circle")
                        }
                        .navigationTitle(receita.nome)
                    }
                }
            }
            Tab("Ajustes", systemImage: "gearshape") {
                Button("Sobre o app") { mostrandoSobre = true }
                    .sheet(isPresented: $mostrandoSobre) {
                        Text("Feito com SwiftUI").presentationDetents([.medium])
                    }
            }
        }
    }
}

#Preview {
    ReceitasView()
}
