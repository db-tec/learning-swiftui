# Módulo 11: Buscando dados na internet

**Nível:** avançado · **Tempo sugerido:** 6 a 8 horas · **Pré-requisito:** nível intermediário

## O caminho dos dados

![App pede, servidor responde JSON, app converte e mostra](imagens/rede.svg)

**JSON** é o formato de texto mais usado para trocar dados:

```json
{ "cep": "01001-000", "logradouro": "Praça da Sé", "uf": "SP" }
```

## 1. Esperar sem travar: async e await

Pense em um restaurante. Você faz o pedido e conversa enquanto a cozinha trabalha. `await` marca o ponto em que o código espera, com a tela livre.

<!-- codigo: scripts/01-async.swift -->
**Arquivo:** [`scripts/01-async.swift`](scripts/01-async.swift)

```swift
import Foundation

func prepararCafe() async throws -> String {
    try await Task.sleep(for: .milliseconds(300))
    return "café"
}

func prepararPao() async throws -> String {
    try await Task.sleep(for: .milliseconds(300))
    return "pão"
}

let relogio = ContinuousClock()

let emSequencia = try await relogio.measure {
    _ = try await prepararCafe()
    _ = try await prepararPao()
}

let aoMesmoTempo = try await relogio.measure {
    async let cafe = prepararCafe() // começa já
    async let pao = prepararPao()   // começa já também
    print("Pronto: \(try await cafe) e \(try await pao)")
}

print("Uma tarefa por vez foi mais lento? \(emSequencia > aoMesmoTempo)")
```
<!-- fim -->
<!-- saida: scripts/01-async.swift -->
**O que aparece ao executar:**

```text
Pronto: café e pão
Uma tarefa por vez foi mais lento? true
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você põe o pão na torradeira e, **enquanto espera**, passa o café. Fazer os dois juntos é mais rápido do que esperar um para começar o outro.

| Código | O que faz |
|---|---|
| `async` | "Esta função pode demorar." |
| `await` | "Espere aqui o resultado, sem travar o resto." |
| `Task.sleep(for: .milliseconds(300))` | Finge um trabalho demorado: dorme 0,3 segundo. |
| `async let cafe = ...` | Começa agora e deixa para esperar depois. |
| `relogio.measure { }` | Um cronômetro: mede quanto o bloco demorou. |
| `_ =` | "Não vou usar este resultado." |

**👣 O que acontece, em ordem:**

1. Primeiro jeito: café (0,3 s) e **depois** pão (0,3 s), cerca de 0,6 s.
2. Segundo jeito: os dois começam juntos, cerca de 0,3 s.
3. A comparação confirma: um por vez demorou mais.

**🧪 Experimente:** Acrescente `prepararSuco` nos dois jeitos. Qual tempo cresce mais?

## 2. Buscar um CEP de verdade

Este exemplo usa o serviço público [ViaCEP](https://viacep.com.br). Repare no `enum EstadoDaBusca`: toda tela com internet tem quatro situações, e você precisa desenhar todas.

![Parado, carregando, sucesso e falha](imagens/estados.svg)

<!-- codigo: exemplos/BuscaCepView.swift -->
**Arquivo:** [`exemplos/BuscaCepView.swift`](exemplos/BuscaCepView.swift)

```swift
import SwiftUI

// Decodable: o Swift converte o JSON nesta struct.
struct Endereco: Decodable, Equatable {
    let cep: String
    let logradouro: String
    let bairro: String
    let localidade: String
    let uf: String
}

enum ErroDeCep: LocalizedError {
    case formatoInvalido, naoEncontrado, servidor

    var errorDescription: String? {
        switch self {
        case .formatoInvalido: "Digite os 8 números do CEP."
        case .naoEncontrado: "CEP não encontrado."
        case .servidor: "O serviço está fora do ar. Tente de novo."
        }
    }
}

struct ServicoDeCep {
    // O ViaCEP responde {"erro": ...} quando o CEP não existe.
    private struct RespostaDeErro: Decodable { let erro: String }

    func buscar(_ cep: String) async throws -> Endereco {
        let numeros = cep.filter(\.isNumber)
        guard numeros.count == 8,
              let url = URL(string: "https://viacep.com.br/ws/\(numeros)/json/")
        else { throw ErroDeCep.formatoInvalido }

        // await: espera a resposta sem travar a tela.
        let (dados, resposta) = try await URLSession.shared.data(from: url)
        guard (resposta as? HTTPURLResponse)?.statusCode == 200 else {
            throw ErroDeCep.servidor
        }
        if (try? JSONDecoder().decode(RespostaDeErro.self, from: dados)) != nil {
            throw ErroDeCep.naoEncontrado
        }
        return try JSONDecoder().decode(Endereco.self, from: dados)
    }
}

// Um enum evita combinações impossíveis, como "carregando" e "erro" juntos.
enum EstadoDaBusca {
    case parado
    case carregando
    case sucesso(Endereco)
    case falha(String)
}

struct BuscaCepView: View {
    @State private var cep = "01001-000"
    @State private var estado: EstadoDaBusca
    @State private var busca: Task<Void, Never>?

    init(estado: EstadoDaBusca = .parado) {
        _estado = State(initialValue: estado)
    }

    var body: some View {
        Form {
            Section("CEP") {
                TextField("00000-000", text: $cep).keyboardType(.numberPad)
                Button("Buscar", action: buscar)
            }
            Section("Resultado") {
                switch estado {
                case .parado:
                    Text("Faça uma busca").foregroundStyle(.secondary)
                case .carregando:
                    ProgressView("Buscando…")
                case .sucesso(let endereco):
                    LabeledContent("Rua", value: endereco.logradouro)
                    LabeledContent("Bairro", value: endereco.bairro)
                    LabeledContent("Cidade", value: "\(endereco.localidade) - \(endereco.uf)")
                case .falha(let mensagem):
                    Label(mensagem, systemImage: "wifi.exclamationmark")
                        .foregroundStyle(.red)
                    Button("Tentar de novo", action: buscar)
                }
            }
        }
        .onDisappear { busca?.cancel() }
    }

    private func buscar() {
        busca?.cancel() // uma busca nova cancela a anterior
        busca = Task {
            estado = .carregando
            do {
                let endereco = try await ServicoDeCep().buscar(cep)
                guard !Task.isCancelled else { return }
                estado = .sucesso(endereco)
            } catch {
                guard !Task.isCancelled else { return }
                estado = .falha(error.localizedDescription)
            }
        }
    }
}

extension Endereco {
    static let exemplo = Endereco(cep: "01001-000", logradouro: "Praça da Sé", bairro: "Sé", localidade: "São Paulo", uf: "SP")
}

#Preview {
    BuscaCepView()
}
```
<!-- fim -->
<!-- telas: BuscaCepView, BuscaCepView-sucesso, BuscaCepView-falha -->
<p align="center" class="telas">
  <img src="imagens/BuscaCepView.png" alt="Tela do exemplo BuscaCepView no iPhone" width="230">
  <img src="imagens/BuscaCepView-sucesso.png" alt="Tela do exemplo BuscaCepView-sucesso no iPhone" width="230">
  <img src="imagens/BuscaCepView-falha.png" alt="Tela do exemplo BuscaCepView-falha no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você manda uma carta perguntando "que rua é esta?". Enquanto o carteiro não volta, mostra "aguardando". Depois chega a resposta, ou a notícia de que não deu certo.

| Código | O que faz |
|---|---|
| `Decodable` | Ensina o Swift a ler o JSON e preencher a struct. Os nomes precisam ser iguais aos do JSON. |
| `LocalizedError` | Um erro que sabe se explicar em português. |
| `cep.filter(\.isNumber)` | Tira o traço e deixa só os números. |
| `URL(string: ...)` | Transforma o texto em endereço de internet. |
| `URLSession.shared.data(from: url)` | O carteiro: vai ao endereço e volta com dados e resposta. |
| `statusCode == 200` | 200 significa "deu certo". 404 significa "não achei". |
| `as? HTTPURLResponse` | "Se for uma resposta da web, trate como tal." |
| `JSONDecoder().decode(...)` | Traduz o JSON para `Endereco`. |
| `enum EstadoDaBusca` | As quatro situações da tela. Só uma vale por vez. |
| `ProgressView` | A rodinha de "carregando". |
| `Task { }` | Abre um caminho para código que usa `await`, a partir de um botão. |
| `busca?.cancel()` | Se já existe uma busca, desista dela. |
| `Task.isCancelled` | "Alguém pediu para eu parar?" |

**👣 O que acontece, em ordem:**

1. Você toca em Buscar.
2. A busca antiga é cancelada.
3. O estado vira `carregando` e aparece a rodinha.
4. O `await` espera a resposta.
5. Se deu certo, `sucesso`; se não, `falha`.
6. O `switch` desenha a parte certa.

**🧪 Experimente:** Busque o CEP da sua escola. Depois tente `123`. Qual mensagem aparece?

### Pontos importantes

- `URLSession` **não** considera erro uma resposta 404 ou 500. Confira o `statusCode`.
- Cancele a busca antiga ao começar outra. Senão, uma resposta atrasada pode substituir a nova.
- `.task { }` inicia o trabalho quando a tela aparece e cancela quando ela some.

> **Segurança:** não coloque chaves secretas no app. Qualquer pessoa pode extraí-las do arquivo publicado. Deixe segredos em um servidor seu (módulo 16).

## 3. Erros de concorrência no Swift 6

| Mensagem | O que significa |
|---|---|
| "Main actor-isolated..." | Algo de tela está sendo usado fora da linha principal |
| "Sending ... risks causing data races" | Dois lugares podem mexer no mesmo dado ao mesmo tempo |

Projetos novos do Xcode já deixam seu código na linha principal (`MainActor`). Isso evita a maioria desses erros.

## Exercício

Mostre uma lista vinda de `https://jsonplaceholder.typicode.com/posts?_limit=10`, com carregamento, erro e "puxar para atualizar".

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Abra o endereço no navegador e veja os nomes dos campos.
2. Crie uma `struct` `Decodable` com esses nomes.
3. Escreva `carregar()` com `await`.
4. Chame a função em `.task` e em `.refreshable`.
5. Mostre a rodinha quando a lista estiver vazia e a mensagem quando houver erro.

<!-- solucao: PostagensView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/PostagensView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/PostagensView.swift`](solucoes/PostagensView.swift)
<!-- fim -->

## Teste sua memória

1. O que `await` faz com a tela?
2. Por que conferir o `statusCode`?

### Respostas
1. Nada de ruim: o código espera e a tela continua respondendo.
2. Porque uma resposta 404 ou 500 não gera erro sozinha.
