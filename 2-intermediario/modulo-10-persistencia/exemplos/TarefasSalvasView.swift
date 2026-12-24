// exemplo: Banco de dados com SwiftData
import SwiftData
import SwiftUI

// @Model transforma a classe em uma "tabela" do banco.
@Model
final class TarefaSalva {
    var titulo: String
    var concluida: Bool
    var criadaEm: Date

    init(titulo: String, concluida: Bool = false, criadaEm: Date = .now) {
        self.titulo = titulo
        self.concluida = concluida
        self.criadaEm = criadaEm
    }
}

struct TarefasSalvasView: View {
    @Environment(\.modelContext) private var banco
    // @Query lê o banco e atualiza a tela quando algo muda.
    @Query(sort: \TarefaSalva.criadaEm, order: .reverse) private var tarefas: [TarefaSalva]
    @State private var titulo = ""

    var body: some View {
        NavigationStack {
            List {
                HStack {
                    TextField("Nova tarefa", text: $titulo)
                    Button("Salvar", action: salvar).disabled(titulo.isEmpty)
                }
                ForEach(tarefas) { tarefa in
                    Button {
                        tarefa.concluida.toggle()
                    } label: {
                        Label(tarefa.titulo, systemImage: tarefa.concluida ? "checkmark.circle.fill" : "circle")
                    }
                }
                .onDelete { posicoes in
                    for posicao in posicoes { banco.delete(tarefas[posicao]) }
                }
            }
            .navigationTitle("Tarefas salvas")
        }
    }

    private func salvar() {
        banco.insert(TarefaSalva(titulo: titulo))
        titulo = ""
    }
}

extension ModelContainer {
    /// Banco temporário, só na memória: ideal para previews e testes.
    static var tarefasDeExemplo: ModelContainer {
        let configuracao = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: TarefaSalva.self, configurations: configuracao)
        container.mainContext.insert(TarefaSalva(titulo: "Ler o módulo 10", concluida: true))
        container.mainContext.insert(TarefaSalva(titulo: "Criar meu primeiro @Model"))
        return container
    }
}

// captura: TarefasSalvasView | TarefasSalvasView().modelContainer(.tarefasDeExemplo)
#Preview {
    TarefasSalvasView().modelContainer(.tarefasDeExemplo)
}
