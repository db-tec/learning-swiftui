// exemplo: Solução: lista vinda da internet
import SwiftUI

struct Postagem: Decodable, Identifiable {
    let id: Int
    let title: String
    let body: String
}

struct PostagensView: View {
    @State private var postagens: [Postagem] = []
    @State private var erro: String?

    var body: some View {
        NavigationStack {
            List(postagens) { postagem in
                VStack(alignment: .leading) {
                    Text(postagem.title).font(.headline)
                    Text(postagem.body).font(.caption).foregroundStyle(.secondary)
                }
            }
            .overlay {
                if let erro {
                    ContentUnavailableView("Algo deu errado", systemImage: "wifi.slash", description: Text(erro))
                } else if postagens.isEmpty {
                    ProgressView()
                }
            }
            .navigationTitle("Postagens")
            .task { await carregar() }        // roda quando a tela aparece
            .refreshable { await carregar() } // puxar para atualizar
        }
    }

    private func carregar() async {
        do {
            let url = URL(string: "https://jsonplaceholder.typicode.com/posts?_limit=10")!
            let (dados, resposta) = try await URLSession.shared.data(from: url)
            guard (resposta as? HTTPURLResponse)?.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            postagens = try JSONDecoder().decode([Postagem].self, from: dados)
            erro = nil
        } catch is CancellationError {
            // A tela fechou: não há o que mostrar.
        } catch let falha as URLError where falha.code == .cancelled {
            // O mesmo caso, avisado pelo URLSession.
        } catch {
            erro = error.localizedDescription
        }
    }
}

#Preview {
    PostagensView()
}
