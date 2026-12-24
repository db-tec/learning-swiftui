import SwiftData
import SwiftUI

struct Exemplo: Identifiable, Hashable {
    let id: String
    let modulo: String
    let titulo: String
    let tela: () -> AnyView

    static func == (a: Exemplo, b: Exemplo) -> Bool { a.id == b.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

@main
struct LaboratorioApp: App {
    var body: some Scene {
        WindowGroup {
            // "-exemplo NomeDaView" abre um exemplo direto (usado nas capturas).
            if let id = UserDefaults.standard.string(forKey: "exemplo"),
               let exemplo = (Catalogo.exemplos + Catalogo.capturas).first(where: { $0.id == id }) {
                exemplo.tela()
            } else {
                MenuView()
            }
        }
    }
}

struct MenuView: View {
    @State private var aberto: Exemplo?

    private var modulos: [String] {
        Array(Set(Catalogo.exemplos.map(\.modulo))).sorted()
    }

    var body: some View {
        NavigationStack {
            List(modulos, id: \.self) { modulo in
                Section(modulo) {
                    ForEach(Catalogo.exemplos.filter { $0.modulo == modulo }) { exemplo in
                        Button(exemplo.titulo) { aberto = exemplo }
                    }
                }
            }
            .navigationTitle("Laboratório")
            .fullScreenCover(item: $aberto) { exemplo in
                exemplo.tela()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .safeAreaInset(edge: .top) {
                        Button("Fechar exemplo", systemImage: "xmark.circle.fill") { aberto = nil }
                            .padding(8)
                    }
            }
        }
    }
}
