// exemplo: Lista de dados
import SwiftUI

// Identifiable: cada item tem um "id" único, como um CPF.
struct Filme: Identifiable, Hashable {
    let id = UUID()
    let titulo: String
    let ano: Int
    let genero: String

    static let exemplos = [
        Filme(titulo: "Central do Brasil", ano: 1998, genero: "Drama"),
        Filme(titulo: "Cidade de Deus", ano: 2002, genero: "Crime"),
        Filme(titulo: "O Auto da Compadecida", ano: 2000, genero: "Comédia"),
        Filme(titulo: "Bacurau", ano: 2019, genero: "Suspense"),
        Filme(titulo: "Que Horas Ela Volta?", ano: 2015, genero: "Drama"),
    ]
}

struct ListaFilmesView: View {
    var body: some View {
        List(Filme.exemplos) { filme in
            HStack {
                Image(systemName: "film").foregroundStyle(.indigo)
                VStack(alignment: .leading) {
                    Text(filme.titulo).font(.headline)
                    Text(filme.genero).foregroundStyle(.secondary)
                }
                Spacer()
                Text(String(filme.ano)).monospacedDigit()
            }
        }
    }
}

#Preview {
    ListaFilmesView()
}
