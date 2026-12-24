# Módulo 16: Swift no servidor e no navegador

**Nível:** publicação (opcional) · **Tempo sugerido:** 5 a 8 horas · **Pré-requisito:** módulo 11

**Você não precisa deste módulo para publicar na App Store.** Ele serve para quando o app tiver login, dados compartilhados ou chaves secretas.

![iPhone conversa com a API, que conversa com o banco](imagens/servidor.svg)

## 1. Uma API com Vapor

[Vapor](https://docs.vapor.codes) é o framework mais conhecido para servidores em Swift. A API de exemplo entrega dicas de hábitos. O código completo está em `api/`.

<!-- codigo: api/Sources/App/Servidor.swift -->
**Arquivo:** [`api/Sources/App/Servidor.swift`](api/Sources/App/Servidor.swift)

```swift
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
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um garçom em uma lanchonete. O app faz um pedido ("quero as dicas"), o garçom reconhece o pedido e traz o prato.

| Código | O que faz |
|---|---|
| `Content` | Permite transformar a struct em JSON e o contrário. |
| `@main` | "O programa começa aqui." |
| `Application.make(.detect())` | Prepara o servidor. |
| `app.get("dicas") { ... }` | "Quando pedirem `/dicas`, responda isto." *GET* significa "buscar". |
| `":id"` | Um espaço que muda. Em `/dicas/2`, o `id` é 2. |
| `dicas.first(where: { ... })` | Procura a primeira dica com aquele número. |
| `throw Abort(.notFound)` | Responde o erro 404: "não achei". |
| `app.execute()` | Abre a lanchonete e fica esperando pedidos. |
| `asyncShutdown()` | Fecha tudo com calma no final. |

**👣 O que acontece, em ordem:**

1. Chega o pedido `/dicas/2`.
2. O Vapor acha a rota com `:id`.
3. Transforma "2" em número.
4. Procura a dica 2.
5. Devolve em JSON.

**🧪 Experimente:** Acrescente a dica 4 e peça `/dicas/4`.

### Executar

```bash
cd api
swift run App
```

A primeira vez demora, porque baixa e compila o Vapor. Depois, em outra janela do Terminal:

```bash
curl http://localhost:8080/dicas/2
```

<!-- api -->
Resposta:

```json
{"id":2,"texto":"Ligue o hábito novo a algo que você já faz."}
```
<!-- fim -->

### Consumir no app

É o mesmo que você fez no módulo 11:

```swift
struct Dica: Decodable, Identifiable {
    let id: Int
    let texto: String
}

func buscarDicas() async throws -> [Dica] {
    let url = URL(string: "https://sua-api.exemplo.com/dicas")!
    let (dados, resposta) = try await URLSession.shared.data(from: url)
    guard (resposta as? HTTPURLResponse)?.statusCode == 200 else {
        throw URLError(.badServerResponse)
    }
    return try JSONDecoder().decode([Dica].self, from: dados)
}
```

Para começar um projeto do zero, o Vapor tem um assistente: `brew install vapor` e `vapor new minha-api -n`.

## 2. Publicar a API

O **Docker** coloca o servidor em uma "caixa" que funciona igual em qualquer hospedagem.

<!-- codigo: api/Dockerfile -->
**Arquivo:** [`api/Dockerfile`](api/Dockerfile)

```dockerfile
# Etapa 1: compila o servidor
FROM swift:6.2-noble AS compilacao
WORKDIR /app
COPY . .
RUN swift build -c release --product App --static-swift-stdlib

# Etapa 2: leva só o programa pronto
FROM ubuntu:noble
RUN apt-get update && apt-get install -y ca-certificates tzdata && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=compilacao /app/.build/release/App ./App
USER nobody
EXPOSE 8080
CMD ["./App", "serve", "--env", "production", "--hostname", "0.0.0.0", "--port", "8080"]
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É uma lancheira pronta: leva o programa e tudo de que ele precisa. Funciona igual em qualquer escola.

| Código | O que faz |
|---|---|
| `FROM swift:... AS compilacao` | Começa em uma cozinha que já tem o Swift. |
| `WORKDIR /app` | Entra na pasta de trabalho. |
| `COPY . .` | Copia seus arquivos para lá. |
| `RUN swift build` | Prepara a comida: compila o programa. |
| `FROM ubuntu:noble` | Pega uma lancheira limpa e pequena. |
| `COPY --from=compilacao` | Leva só o prato pronto, não a cozinha. |
| `USER nobody` | Roda sem poderes de administrador. É mais seguro. |
| `EXPOSE 8080` | Informa por qual porta o servidor atende. |
| `CMD [...]` | O que fazer quando a lancheira for aberta: ligar o servidor. |

**👣 O que acontece, em ordem:**

1. A cozinha compila o programa.
2. A lancheira limpa recebe só o resultado.
3. A hospedagem abre a lancheira e o servidor começa a atender.

**🧪 Experimente:** Leia de novo e encontre onde está escrita a porta 8080. Aparece em dois lugares.

```bash
docker build -t dicas-api .
docker run -p 8080:8080 dicas-api
```

Depois:

1. Escolha uma hospedagem que aceite Docker (um VPS ou um serviço de contêineres).
2. Aponte para o `Dockerfile`, com a porta `8080`.
3. Use `/saude` como endereço de verificação.
4. Ative **HTTPS**. O iPhone bloqueia endereços sem ele.
5. Guarde senhas nas **variáveis de ambiente** da hospedagem, nunca no código.

## 3. Swift no navegador com WebAssembly

O **WebAssembly** permite rodar código Swift no navegador. Serve para reaproveitar **regras**, não telas SwiftUI. Pelo [guia oficial](https://www.swift.org/documentation/articles/wasm-getting-started.html), é preciso instalar as ferramentas do swift.org, mesmo com o Xcode instalado:

```bash
swiftly install 6.4.4
swiftly use 6.4.4
# Copie do guia oficial o comando "swift sdk install", com o endereço e o checksum.
swift sdk list
swift build --swift-sdk swift-6.4.4-RELEASE_wasm
```

Para mexer na página a partir do Swift, a comunidade usa o [JavaScriptKit](https://github.com/swiftwasm/JavaScriptKit). Deixe para depois de publicar o primeiro app.

## Exercício

Crie a rota `GET /dicas/aleatoria`, que devolve uma dica qualquer.

**Solução:**

```swift
app.get("dicas", "aleatoria") { _ -> Dica in
    guard let dica = dicas.randomElement() else { throw Abort(.notFound) }
    return dica
}
```

## Teste sua memória

1. Quando um app precisa de servidor?
2. Onde ficam as senhas?

### Respostas
1. Quando há dados compartilhados entre pessoas ou aparelhos, login ou segredos.
2. Nas variáveis de ambiente do servidor.
