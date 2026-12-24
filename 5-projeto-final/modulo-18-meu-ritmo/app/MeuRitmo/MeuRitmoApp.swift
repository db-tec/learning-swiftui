import SwiftData
import SwiftUI

@main
struct MeuRitmoApp: App {
    private let container: ModelContainer

    init() {
        #if DEBUG
        if CommandLine.arguments.contains("-demo") {
            container = .demonstracao
            return
        }
        #endif
        do {
            container = try ModelContainer(for: Habito.self)
        } catch {
            fatalError("Não foi possível abrir o banco: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            PrincipalView()
        }
        .modelContainer(container)
    }
}

struct PrincipalView: View {
    @State private var aba = UserDefaults.standard.string(forKey: "aba") ?? "hoje"

    var body: some View {
        TabView(selection: $aba) {
            Tab("Hoje", systemImage: "checkmark.circle", value: "hoje") { HojeView() }
            Tab("Progresso", systemImage: "chart.bar", value: "progresso") { ProgressoView() }
            Tab("Ajustes", systemImage: "gearshape", value: "ajustes") { AjustesView() }
        }
    }
}

#if DEBUG
extension ModelContainer {
    /// Dados de mentira, só na memória, para previews e capturas de tela.
    static var demonstracao: ModelContainer {
        let container = try! ModelContainer(for: Habito.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        func dias(_ atras: [Int]) -> [Date] {
            atras.map { Calendar.current.date(byAdding: .day, value: -$0, to: .now)! }
        }
        let habitos = [
            Habito(nome: "Beber água", icone: "drop.fill", cor: .azul, diasFeitos: dias([0, 1, 2, 3, 4, 5, 6])),
            Habito(nome: "Ler 10 páginas", icone: "book.fill", cor: .laranja, diasFeitos: dias([0, 1, 2, 4, 6])),
            Habito(nome: "Caminhar", icone: "figure.walk", cor: .verde, diasFeitos: dias([1, 2, 3, 5])),
            Habito(nome: "Estudar SwiftUI", icone: "swift", cor: .roxo, diasFeitos: dias([0, 1, 3, 4, 5])),
        ]
        habitos.forEach(container.mainContext.insert)
        return container
    }
}
#endif
