// exemplo: Navegar da lista para o detalhe
import SwiftUI

struct LivroDaLoja: Identifiable, Hashable {
    let id: Int
    let titulo: String
    let autor: String

    static let exemplos = [
        LivroDaLoja(id: 1, titulo: "Dom Casmurro", autor: "Machado de Assis"),
        LivroDaLoja(id: 2, titulo: "A Hora da Estrela", autor: "Clarice Lispector"),
        LivroDaLoja(id: 3, titulo: "Vidas Secas", autor: "Graciliano Ramos"),
    ]
}

struct LivrariaView: View {
    // O caminho é uma pilha: o último item é a tela visível.
    @State private var caminho: [LivroDaLoja]

    init(caminho: [LivroDaLoja] = []) {
        _caminho = State(initialValue: caminho)
    }

    var body: some View {
        NavigationStack(path: $caminho) {
            List(LivroDaLoja.exemplos) { livro in
                NavigationLink(livro.titulo, value: livro)
            }
            .navigationTitle("Livraria")
            .navigationDestination(for: LivroDaLoja.self) { livro in
                DetalheLivroView(livro: livro) {
                    caminho.removeAll() // volta para o início
                }
            }
        }
    }
}

struct DetalheLivroView: View {
    let livro: LivroDaLoja
    let aoVoltar: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "book.closed.fill")
                .font(.system(size: 100))
                .foregroundStyle(.brown)
            Text(livro.titulo).font(.title).bold()
            Text(livro.autor).foregroundStyle(.secondary)
            Button("Voltar ao início", action: aoVoltar)
        }
        .navigationTitle("Detalhe")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// captura: LivrariaView-detalhe | LivrariaView(caminho: [LivroDaLoja.exemplos[0]])
#Preview {
    LivrariaView()
}
