// exemplo: Adicionar, marcar, mover e apagar
import SwiftUI

struct Afazer: Identifiable {
    let id = UUID()
    var titulo: String
    var feito = false
}

struct ListaEditavelView: View {
    @State private var novo = ""
    @State private var afazeres = [
        Afazer(titulo: "Estudar listas", feito: true),
        Afazer(titulo: "Fazer o exercício"),
        Afazer(titulo: "Tomar água"),
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        TextField("Nova tarefa", text: $novo)
                            .onSubmit(adicionar)
                        Button("Adicionar", action: adicionar)
                            .disabled(textoLimpo.isEmpty)
                    }
                }

                Section("Tarefas") {
                    // $afazeres permite alterar cada item dentro da linha.
                    ForEach($afazeres) { $afazer in
                        Toggle(afazer.titulo, isOn: $afazer.feito)
                            .strikethrough(afazer.feito)
                    }
                    .onDelete { afazeres.remove(atOffsets: $0) }
                    .onMove { afazeres.move(fromOffsets: $0, toOffset: $1) }
                }
            }
            .navigationTitle("Hoje")
            .toolbar { EditButton() }
        }
    }

    private var textoLimpo: String {
        novo.trimmingCharacters(in: .whitespaces)
    }

    private func adicionar() {
        guard !textoLimpo.isEmpty else { return }
        afazeres.append(Afazer(titulo: textoLimpo))
        novo = ""
    }
}

#Preview {
    ListaEditavelView()
}
