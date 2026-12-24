# Módulo 09: Organizando um app maior

**Nível:** intermediário · **Tempo sugerido:** 6 a 8 horas · **Pré-requisito:** módulo 08

`@State` com valores simples funciona em uma tela. Quando várias telas usam os mesmos dados, crie um objeto compartilhado com `@Observable`.

## A organização em três partes

![Modelo, store e view](imagens/arquitetura.svg)

- **Modelo:** os dados. Normalmente uma `struct`.
- **Store:** guarda o estado e as regras. Uma `class` com `@Observable`.
- **View:** mostra e avisa sobre os toques. Não contém regra de negócio.

## 1. Um carrinho compartilhado

<!-- codigo: exemplos/LojaView.swift -->
**Arquivo:** [`exemplos/LojaView.swift`](exemplos/LojaView.swift)

```swift
import SwiftUI

// 1. MODELO: os dados.
struct ProdutoDaLoja: Identifiable {
    let id: Int
    let nome: String
    let preco: Decimal
}

// 2. LOJA (store): guarda o estado e as regras.
@Observable
final class CarrinhoStore {
    private(set) var itens: [ProdutoDaLoja] = []

    var total: Decimal { itens.reduce(0) { $0 + $1.preco } }

    func adicionar(_ produto: ProdutoDaLoja) { itens.append(produto) }
    func esvaziar() { itens.removeAll() }
}

// 3. VIEW: mostra o estado e avisa sobre os toques.
struct LojaView: View {
    @State private var carrinho: CarrinhoStore

    private let produtos = [
        ProdutoDaLoja(id: 1, nome: "Caneca", preco: 39.9),
        ProdutoDaLoja(id: 2, nome: "Camiseta", preco: 79.9),
        ProdutoDaLoja(id: 3, nome: "Adesivo", preco: 5),
    ]

    init(carrinho: CarrinhoStore = CarrinhoStore()) {
        _carrinho = State(initialValue: carrinho)
    }

    var body: some View {
        NavigationStack {
            List(produtos) { produto in
                HStack {
                    VStack(alignment: .leading) {
                        Text(produto.nome)
                        Text(produto.preco, format: .currency(code: "BRL"))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button("Adicionar") { carrinho.adicionar(produto) }
                        .buttonStyle(.bordered)
                }
            }
            .navigationTitle("Loja")
            .safeAreaInset(edge: .bottom) { ResumoCarrinho() }
        }
        .environment(carrinho) // disponível para todas as views abaixo
    }
}

struct ResumoCarrinho: View {
    @Environment(CarrinhoStore.self) private var carrinho

    var body: some View {
        HStack {
            Text("\(carrinho.itens.count) item(ns)")
            Spacer()
            Text(carrinho.total, format: .currency(code: "BRL")).bold()
            Button("Esvaziar", action: carrinho.esvaziar)
                .disabled(carrinho.itens.isEmpty)
        }
        .padding()
        .background(.bar)
    }
}

extension CarrinhoStore {
    static var comItens: CarrinhoStore {
        let store = CarrinhoStore()
        store.adicionar(ProdutoDaLoja(id: 1, nome: "Caneca", preco: 39.9))
        store.adicionar(ProdutoDaLoja(id: 3, nome: "Adesivo", preco: 5))
        return store
    }
}

#Preview {
    LojaView()
}
```
<!-- fim -->
<!-- telas: LojaView, LojaView-com-itens -->
<p align="center" class="telas">
  <img src="imagens/LojaView.png" alt="Tela do exemplo LojaView no iPhone" width="230">
  <img src="imagens/LojaView-com-itens.png" alt="Tela do exemplo LojaView-com-itens no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Em um mercado, o carrinho é um só. Quem põe um produto e quem está no caixa olham para o **mesmo** carrinho.

| Código | O que faz |
|---|---|
| `@Observable` | Um sininho: quando algo muda aqui dentro, as telas que usam são avisadas. |
| `final class CarrinhoStore` | Uma `class`, para que todas as telas usem o mesmo carrinho. |
| `private(set) var itens` | Todos podem olhar. Só o carrinho pode mexer. |
| `itens.reduce(0) { $0 + $1.preco }` | Começa em 0. `$0` é a soma até agora e `$1` é o próximo produto. |
| `func adicionar(_ produto:)` | A única porta de entrada para colocar produtos. |
| `itens.removeAll()` | Esvazia a lista. |
| `.environment(carrinho)` | Deixa o carrinho no "ar" para as telas de dentro. |
| `@Environment(CarrinhoStore.self)` | Pega o carrinho que está no "ar". |
| `.safeAreaInset(edge: .bottom)` | Prende o resumo no rodapé, sem cobrir a lista. |

**👣 O que acontece, em ordem:**

1. Você toca em Adicionar na Caneca.
2. A tela pede ao carrinho: `adicionar`.
3. `itens` muda e o sininho toca.
4. O `ResumoCarrinho` se atualiza: 1 item, R$ 39,90.

**🧪 Experimente:** Crie no carrinho a função `removerUltimo()`. Dica: use `itens.popLast()`, que não falha com a lista vazia.

Observe:

- `private(set)`: qualquer tela lê os itens, mas só o carrinho altera.
- `.environment(carrinho)` coloca o objeto à disposição das views abaixo.
- `@Environment(CarrinhoStore.self)` pega o objeto. Se ninguém o forneceu, o app fecha. Forneça também no preview.
- `Decimal` é mais adequado para dinheiro do que `Double`.

## 2. Editar o objeto com @Bindable

<!-- codigo: exemplos/EditarPerfilView.swift -->
**Arquivo:** [`exemplos/EditarPerfilView.swift`](exemplos/EditarPerfilView.swift)

```swift
import SwiftUI

@Observable
final class PerfilStore {
    var nome = "Ana"
    var publico = true
}

struct EditarPerfilView: View {
    @State private var perfil = PerfilStore()

    var body: some View {
        VStack {
            Text("Olá, \(perfil.nome)!").font(.largeTitle).padding(.top)
            FormularioPerfil(perfil: perfil)
        }
    }
}

struct FormularioPerfil: View {
    // @Bindable permite usar $ em um objeto que veio de fora.
    @Bindable var perfil: PerfilStore

    var body: some View {
        Form {
            TextField("Nome", text: $perfil.nome)
            Toggle("Perfil público", isOn: $perfil.publico)
        }
    }
}

#Preview {
    EditarPerfilView()
}
```
<!-- fim -->
<!-- telas: EditarPerfilView -->
<p align="center" class="telas">
  <img src="imagens/EditarPerfilView.png" alt="Tela do exemplo EditarPerfilView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um cartaz na parede e um controle remoto que altera o cartaz. O `@Bindable` é o que coloca pilha no controle.

| Código | O que faz |
|---|---|
| `perfil.nome` | Lê o nome guardado no objeto. |
| `@Bindable var perfil` | Permite usar `$perfil.nome` em um objeto recebido. |
| `$perfil.nome` | O fio que liga o campo de texto ao nome. |
| `.padding(.top)` | Espaço só em cima. |

**👣 O que acontece, em ordem:**

1. Você digita no campo.
2. O fio grava em `perfil.nome`.
3. O objeto avisa quem está olhando.
4. O "Olá" de cima muda junto, letra por letra.

**🧪 Experimente:** Mostre "Perfil escondido" quando `publico` for `false`.

## Qual usar?

| Situação | Use |
|---|---|
| Esta view cria e guarda o objeto | `@State private var store = Store()` |
| Recebo o objeto e só leio | `let store: Store` |
| Recebo o objeto e preciso de `$` | `@Bindable var store: Store` |
| Muitas telas precisam dele | `.environment(store)` |

> **Ao ler tutoriais antigos:** `ObservableObject`, `@Published`, `@StateObject` e `@EnvironmentObject` são a forma anterior a 2023. Ainda funcionam, mas em código novo prefira `@Observable`.

## Como dividir em pastas

```text
MeuApp/
├── Modelos/    dados
├── Regras/     cálculos sem tela
├── Servicos/   internet, notificações
└── Telas/      views
```

Não complique cedo. Um app pequeno pode começar com três arquivos.

## Exercício

Faça um placar de jogo: um store com os gols, a situação ("Empate", "Casa vencendo") e a ação de reiniciar. A view não deve conter `if` para calcular quem vence.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Crie a classe com `@Observable` e os dois placares.
2. Crie uma função para cada ação: gol da casa, gol do visitante, reiniciar.
3. A frase da situação sai dos números: propriedade calculada.
4. Só então desenhe a tela, chamando as funções.

<!-- solucao: PlacarView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/PlacarView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/PlacarView.swift`](solucoes/PlacarView.swift)
<!-- fim -->

## Teste sua memória

1. Por que o store é uma `class`?
2. Quando usar `@Bindable`?

### Respostas
1. Porque várias telas precisam compartilhar o mesmo objeto.
2. Quando recebo um objeto observável e um controle precisa do `$`.
