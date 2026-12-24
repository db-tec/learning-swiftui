// exemplo: Solução: diário com humor
import SwiftData
import SwiftUI

@Model
final class PaginaDoDiario {
    var texto: String
    var humor: String
    var data: Date

    init(texto: String, humor: String, data: Date = .now) {
        self.texto = texto
        self.humor = humor
        self.data = data
    }
}

struct DiarioView: View {
    @Environment(\.modelContext) private var banco
    @Query(sort: \PaginaDoDiario.data, order: .reverse) private var paginas: [PaginaDoDiario]
    @State private var texto = ""
    @State private var humor = "🙂"

    var body: some View {
        NavigationStack {
            List {
                Section("Como foi o dia?") {
                    Picker("Humor", selection: $humor) {
                        ForEach(["😀", "🙂", "😐", "😞"], id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)
                    TextField("Escreva aqui", text: $texto, axis: .vertical)
                    Button("Guardar") {
                        banco.insert(PaginaDoDiario(texto: texto, humor: humor))
                        texto = ""
                    }
                    .disabled(texto.isEmpty)
                }
                ForEach(paginas) { pagina in
                    HStack {
                        Text(pagina.humor).font(.largeTitle)
                        VStack(alignment: .leading) {
                            Text(pagina.texto)
                            Text(pagina.data, format: .dateTime.day().month().hour().minute())
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { for posicao in $0 { banco.delete(paginas[posicao]) } }
            }
            .navigationTitle("Diário")
        }
    }
}

extension ModelContainer {
    static var diarioDeExemplo: ModelContainer {
        let container = try! ModelContainer(for: PaginaDoDiario.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(PaginaDoDiario(texto: "Entendi o SwiftData!", humor: "😀"))
        return container
    }
}

// captura: DiarioView | DiarioView().modelContainer(.diarioDeExemplo)
#Preview {
    DiarioView().modelContainer(.diarioDeExemplo)
}
