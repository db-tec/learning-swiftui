import Vapor

// Content = pode virar JSON e voltar.
struct Dica: Content {
    let id: Int
    let texto: String
}

private let dicas = [
    Dica(id: 1, texto: "Comece com um hábito de dois minutos."),
    Dica(id: 2, texto: "Ligue o hábito novo a algo que você já faz."),
    Dica(id: 3, texto: "Falhou um dia? Volte no seguinte."),
]

@main
struct Servidor {
    static func main() async throws {
        let app = try await Application.make(.detect())

        // GET /saude: usado pela hospedagem para saber se está tudo bem.
        app.get("saude") { _ in "ok" }

        // GET /dicas: devolve a lista em JSON.
        app.get("dicas") { _ in dicas }

        // GET /dicas/2: devolve uma dica, ou erro 404.
        app.get("dicas", ":id") { pedido -> Dica in
            guard let id = pedido.parameters.get("id", as: Int.self),
                  let dica = dicas.first(where: { $0.id == id })
            else { throw Abort(.notFound, reason: "Dica não encontrada") }
            return dica
        }

        do {
            try await app.execute()
        } catch {
            app.logger.report(error: error)
            try? await app.asyncShutdown()
            throw error
        }
        try await app.asyncShutdown()
    }
}
