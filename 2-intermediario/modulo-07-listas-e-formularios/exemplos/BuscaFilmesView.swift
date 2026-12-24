// exemplo: Lista com busca
import SwiftUI

struct BuscaFilmesView: View {
    @State private var busca: String

    init(busca: String = "") {
        _busca = State(initialValue: busca)
    }

    private var resultado: [Filme] {
        guard !busca.isEmpty else { return Filme.exemplos }
        // Ignora acentos e diferença entre maiúsculas e minúsculas.
        return Filme.exemplos.filter { $0.titulo.localizedStandardContains(busca) }
    }

    var body: some View {
        NavigationStack {
            List(resultado) { filme in
                Text(filme.titulo)
            }
            .navigationTitle("Filmes")
            .searchable(text: $busca, prompt: "Buscar filme")
            .overlay {
                if resultado.isEmpty {
                    ContentUnavailableView.search(text: busca)
                }
            }
        }
    }
}

// captura: BuscaFilmesView-vazio | BuscaFilmesView(busca: "xyz")
#Preview {
    BuscaFilmesView()
}
