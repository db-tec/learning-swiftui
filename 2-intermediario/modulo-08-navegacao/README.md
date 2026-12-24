# Módulo 08: Navegação entre telas

**Nível:** intermediário · **Tempo sugerido:** 5 a 7 horas · **Pré-requisito:** módulo 07

## Qual navegação usar?

![Pilha, abas ou folha](imagens/navegacao.svg)

| Objetivo | Use |
|---|---|
| Entrar em um detalhe e voltar | `NavigationStack` |
| Alternar entre áreas principais | `TabView` |
| Fazer uma tarefa curta e fechar | `.sheet` |
| Pedir confirmação | `.confirmationDialog` |
| Dar um aviso importante | `.alert` |

## 1. Da lista para o detalhe

O link leva um **valor**. O `navigationDestination` diz qual tela mostrar para aquele tipo de valor.

<!-- codigo: exemplos/LivrariaView.swift -->
**Arquivo:** [`exemplos/LivrariaView.swift`](exemplos/LivrariaView.swift)

```swift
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

#Preview {
    LivrariaView()
}
```
<!-- fim -->
<!-- telas: LivrariaView, LivrariaView-detalhe -->
<p align="center" class="telas">
  <img src="imagens/LivrariaView.png" alt="Tela do exemplo LivrariaView no iPhone" width="230">
  <img src="imagens/LivrariaView-detalhe.png" alt="Tela do exemplo LivrariaView-detalhe no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** As telas são cartas empilhadas. Abrir um livro coloca uma carta em cima. Voltar tira a carta de cima.

| Código | O que faz |
|---|---|
| `@State private var caminho` | A pilha de cartas. Vazia, mostra a primeira tela. |
| `NavigationStack(path: $caminho)` | A mesa onde as cartas são empilhadas. |
| `NavigationLink(livro.titulo, value: livro)` | Uma linha que, ao ser tocada, coloca o livro na pilha. |
| `.navigationDestination(for: ...)` | A regra: "quando chegar um livro, mostre esta tela". |
| `{ caminho.removeAll() }` | Tira todas as cartas: volta ao começo. |
| `let aoVoltar: () -> Void` | O detalhe recebe uma ação pronta e não precisa saber como ela funciona. |
| `.navigationBarTitleDisplayMode(.inline)` | Título pequeno, no centro. |

**👣 O que acontece, em ordem:**

1. Você toca em "Dom Casmurro".
2. O livro entra em `caminho`.
3. O `navigationDestination` cria a tela de detalhe.
4. "Voltar ao início" esvazia a pilha.
5. A lista reaparece.

**🧪 Experimente:** Acrescente um livro com `id: 4`. Você precisou criar outra tela? Por que não?

## 2. Abas

<!-- codigo: exemplos/AbasView.swift -->
**Arquivo:** [`exemplos/AbasView.swift`](exemplos/AbasView.swift)

```swift
import SwiftUI

struct AbasView: View {
    var body: some View {
        TabView {
            Tab("Início", systemImage: "house") {
                Text("Tela inicial").font(.title)
            }
            Tab("Pedidos", systemImage: "bag") {
                Text("Seus pedidos").font(.title)
            }
            .badge(3)
            Tab("Perfil", systemImage: "person") {
                Text("Seu perfil").font(.title)
            }
        }
    }
}

#Preview {
    AbasView()
}
```
<!-- fim -->
<!-- telas: AbasView -->
<p align="center" class="telas">
  <img src="imagens/AbasView.png" alt="Tela do exemplo AbasView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** São as divisórias de um caderno: um toque leva você a cada matéria, sem perder a página das outras.

| Código | O que faz |
|---|---|
| `TabView` | O caderno com divisórias. |
| `Tab("Início", systemImage: "house")` | Uma divisória, com nome e ícone. Nas chaves, o conteúdo. |
| `.badge(3)` | A bolinha vermelha com um número. |

**👣 O que acontece, em ordem:**

1. O app abre na primeira aba.
2. Você toca em Pedidos.
3. O SwiftUI troca o conteúdo e destaca o ícone.

**🧪 Experimente:** Crie uma quarta aba chamada "Buscar", com o ícone `magnifyingglass`.

Cada aba deve ter seu próprio `NavigationStack`. Assim, cada uma lembra onde a pessoa parou.

## 3. Folha e confirmação

<!-- codigo: exemplos/FolhaView.swift -->
**Arquivo:** [`exemplos/FolhaView.swift`](exemplos/FolhaView.swift)

```swift
import SwiftUI

struct FolhaView: View {
    @State private var mostrandoFolha: Bool
    @State private var confirmandoSaida = false
    @State private var nota = "Nenhuma nota ainda"

    init(mostrandoFolha: Bool = false) {
        _mostrandoFolha = State(initialValue: mostrandoFolha)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(nota).font(.title3)
            Button("Escrever nota") { mostrandoFolha = true }
                .buttonStyle(.borderedProminent)
            Button("Apagar nota", role: .destructive) { confirmandoSaida = true }
        }
        .sheet(isPresented: $mostrandoFolha) {
            NovaNotaView { nota = $0 }
                .presentationDetents([.medium])
        }
        .confirmationDialog("Apagar a nota?", isPresented: $confirmandoSaida, titleVisibility: .visible) {
            Button("Apagar", role: .destructive) { nota = "Nenhuma nota ainda" }
            Button("Cancelar", role: .cancel) { }
        }
    }
}

struct NovaNotaView: View {
    @Environment(\.dismiss) private var fechar
    @State private var texto = ""
    let aoSalvar: (String) -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField("O que você quer lembrar?", text: $texto)
            }
            .navigationTitle("Nova nota")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { fechar() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        aoSalvar(texto)
                        fechar()
                    }
                    .disabled(texto.isEmpty)
                }
            }
        }
    }
}

#Preview {
    FolhaView()
}
```
<!-- fim -->
<!-- telas: FolhaView, FolhaView-aberta -->
<p align="center" class="telas">
  <img src="imagens/FolhaView.png" alt="Tela do exemplo FolhaView no iPhone" width="230">
  <img src="imagens/FolhaView-aberta.png" alt="Tela do exemplo FolhaView-aberta no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** A folha é um bilhete que sobe na frente da tela. Você escreve e entrega (Salvar) ou joga fora (Cancelar).

| Código | O que faz |
|---|---|
| `mostrandoFolha` | Um "sim ou não" que diz se o bilhete está aberto. |
| `.sheet(isPresented: $mostrandoFolha)` | Mostra a folha quando o valor é `true`. |
| `.presentationDetents([.medium])` | A folha ocupa metade da tela. |
| `.confirmationDialog` | Pergunta "tem certeza?" antes de apagar. |
| `@Environment(\.dismiss)` | Pega emprestada do sistema a ação de fechar. |
| `fechar()` | Fecha esta folha. |
| `let aoSalvar: (String) -> Void` | A folha devolve o texto por aqui. |
| `NovaNotaView { nota = $0 }` | O pai diz: "quando salvar, guarde o texto (`$0`) em `nota`". |
| `ToolbarItem(placement: ...)` | Coloca o botão no lugar certo da barra. |

**👣 O que acontece, em ordem:**

1. Você toca em "Escrever nota".
2. `mostrandoFolha` vira `true` e a folha sobe.
3. Você escreve e toca em Salvar.
4. `aoSalvar` entrega o texto ao pai.
5. `fechar()` guarda a folha.
6. A nota aparece.

**🧪 Experimente:** Troque `[.medium]` por `[.medium, .large]` e puxe a folha para cima.

`@Environment(\.dismiss)` entrega uma ação que fecha a tela atual.

## Erros comuns

| Erro | Correção |
|---|---|
| O título não aparece | `.navigationTitle` vai **dentro** do `NavigationStack` |
| O link fica cinza | Falta o `navigationDestination` daquele tipo |
| Duas barras de título | Há um `NavigationStack` dentro de outro |

## Exercício

Crie um app de receitas com duas abas. Na primeira, lista e detalhe com os passos. Na segunda, um botão "Sobre" que abre uma folha.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Comece pela `TabView` com duas abas vazias.
2. Na primeira, coloque um `NavigationStack` com a lista.
3. Acrescente o `navigationDestination` para `Receita`.
4. Na segunda, um botão muda um `@State` para `true` e abre a `.sheet`.

<!-- solucao: ReceitasView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/ReceitasView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/ReceitasView.swift`](solucoes/ReceitasView.swift)
<!-- fim -->

## Teste sua memória

1. Quando usar `.sheet` em vez de `NavigationLink`?
2. O que é o `path` do `NavigationStack`?

### Respostas
1. Para uma tarefa curta e separada, que a pessoa conclui ou cancela.
2. A pilha de telas abertas. Alterar o `path` navega pelo código.
