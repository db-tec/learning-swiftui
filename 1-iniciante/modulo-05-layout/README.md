# Módulo 05: Organizando a tela

**Nível:** iniciante · **Tempo sugerido:** 5 a 7 horas · **Pré-requisito:** módulo 04

Quase toda tela é feita de três pilhas combinadas.

## 1. As três pilhas

![VStack na vertical, HStack na horizontal, ZStack em camadas](imagens/pilhas.svg)

<!-- codigo: exemplos/PilhasView.swift -->
**Arquivo:** [`exemplos/PilhasView.swift`](exemplos/PilhasView.swift)

```swift
import SwiftUI

struct Bloco: View {
    let numero: Int
    let cor: Color

    var body: some View {
        Text("\(numero)")
            .font(.title).bold()
            .foregroundStyle(.white)
            .frame(width: 64, height: 64)
            .background(cor, in: .rect(cornerRadius: 12))
    }
}

struct PilhasView: View {
    var body: some View {
        VStack(spacing: 24) {
            Text("HStack: lado a lado")
            HStack(spacing: 12) {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green)
                Bloco(numero: 3, cor: .blue)
            }

            Text("VStack: um embaixo do outro")
            VStack(spacing: 12) {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green)
                Bloco(numero: 3, cor: .blue)
            }

            Text("ZStack: um sobre o outro")
            ZStack {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green).offset(x: 24, y: 24)
                Bloco(numero: 3, cor: .blue).offset(x: 48, y: 48)
            }
        }
        .font(.headline)
    }
}

#Preview {
    PilhasView()
}
```
<!-- fim -->
<!-- telas: PilhasView -->
<p align="center" class="telas">
  <img src="imagens/PilhasView.png" alt="Tela do exemplo PilhasView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** `VStack` é uma torre de blocos. `HStack` é um trem de vagões. `ZStack` é um sanduíche visto de cima: o último ingrediente fica por cima.

| Código | O que faz |
|---|---|
| `Bloco(numero: 1, cor: .red)` | Usa a peça `Bloco`, criada no começo do arquivo. |
| `"\(numero)"` | Transforma o número em texto, porque `Text` precisa de texto. |
| `.frame(width: 64, height: 64)` | Tamanho exato: 64 por 64. |
| `.offset(x: 24, y: 24)` | Empurra 24 pontos para a direita e 24 para baixo, só no desenho. |

**👣 O que acontece, em ordem:**

1. A pilha maior é um `VStack`.
2. Dentro dela há títulos e outras pilhas.
3. O `ZStack` desenha o 1, depois o 2 por cima e depois o 3.

**🧪 Experimente:** No `ZStack`, coloque o bloco vermelho por último. Quem fica na frente agora?

## 2. Espaço

<!-- codigo: exemplos/EspacoView.swift -->
**Arquivo:** [`exemplos/EspacoView.swift`](exemplos/EspacoView.swift)

```swift
import SwiftUI

struct EspacoView: View {
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Esquerda")
                Spacer() // empurra os vizinhos para as pontas
                Text("Direita")
            }
            .padding()
            .background(.blue.opacity(0.15))

            Text("Largura toda")
                .frame(maxWidth: .infinity)
                .padding()
                .background(.green.opacity(0.2))

            Text("Largura toda, alinhado à esquerda")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.orange.opacity(0.2))

            Text("200 × 80")
                .frame(width: 200, height: 80)
                .background(.purple.opacity(0.2))

            Spacer() // empurra tudo para cima

            Text("Rodapé").foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    EspacoView()
}
```
<!-- fim -->
<!-- telas: EspacoView -->
<p align="center" class="telas">
  <img src="imagens/EspacoView.png" alt="Tela do exemplo EspacoView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Imagine crianças em um banco. O `Spacer` é uma mola entre elas. O `padding` é o casaco fofo de cada uma. O `frame` é o tamanho do lugar reservado.

| Código | O que faz |
|---|---|
| `Spacer() dentro de HStack` | Empurra para os **lados**: um fica na esquerda, outro na direita. |
| `Spacer() dentro de VStack` | Empurra para **cima e para baixo**. |
| `.frame(maxWidth: .infinity)` | "Pode ocupar toda a largura que houver." |
| `alignment: .leading` | Dentro desse espaço, encoste na esquerda. |
| `.opacity(0.15)` | Deixa a cor quase transparente. |

**👣 O que acontece, em ordem:**

1. As quatro caixas são colocadas de cima para baixo.
2. O `Spacer` ocupa todo o espaço que sobrou.
3. O rodapé é empurrado para o fim da tela.

**🧪 Experimente:** Apague o `Spacer()` de baixo. Para onde o rodapé vai?

| Ferramenta | Para que serve |
|---|---|
| `spacing:` | Distância entre os itens da pilha |
| `.padding()` | Respiro em volta de um item |
| `Spacer()` | Empurra os vizinhos para longe |
| `.frame(maxWidth: .infinity)` | Ocupa toda a largura |

### Como o SwiftUI decide os tamanhos

![O pai oferece espaço, o filho escolhe o tamanho, o pai posiciona](imagens/layout.svg)

Se um item não ficou onde você queria, pinte-o com `.background(.red)`. Assim você enxerga o tamanho real dele.

## 3. ZStack na prática

<!-- codigo: exemplos/CapaAlbumView.swift -->
**Arquivo:** [`exemplos/CapaAlbumView.swift`](exemplos/CapaAlbumView.swift)

```swift
import SwiftUI

struct CapaAlbumView: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [.purple, .pink, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image(systemName: "music.note")
                .font(.system(size: 140))
                .foregroundStyle(.white.opacity(0.3))
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(alignment: .leading) {
                Text("Noites de Verão").font(.title).bold()
                Text("Banda Exemplo • 2026")
            }
            .foregroundStyle(.white)
            .padding()
        }
        .frame(width: 320, height: 320)
        .clipShape(.rect(cornerRadius: 24))
        .shadow(radius: 12)
    }
}

#Preview {
    CapaAlbumView()
}
```
<!-- fim -->
<!-- telas: CapaAlbumView -->
<p align="center" class="telas">
  <img src="imagens/CapaAlbumView.png" alt="Tela do exemplo CapaAlbumView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É uma colagem em três camadas: primeiro o papel colorido, depois o desenho da nota musical e por fim o título.

| Código | O que faz |
|---|---|
| `ZStack(alignment: .bottomLeading)` | Empilha em camadas e encosta tudo embaixo, à esquerda. |
| `LinearGradient` | Uma tinta que muda de cor aos poucos. |
| `startPoint / endPoint` | De onde a cor sai e até onde ela vai. |
| `maxWidth: .infinity, maxHeight: .infinity` | A nota ocupa a capa inteira, então fica no **centro**. |
| `.shadow(radius: 12)` | Uma sombra suave atrás. |

**👣 O que acontece, em ordem:**

1. Pinta o fundo.
2. Coloca a nota transparente.
3. Escreve o título no canto.
4. Limita tudo a 320 × 320.
5. Recorta os cantos.
6. Põe a sombra.

**🧪 Experimente:** Troque `.bottomLeading` por `.topTrailing`. Para qual canto o título vai?

## 4. Grade com rolagem

O prefixo **Lazy** ("preguiçoso") cria os itens só quando vão aparecer. É o ideal para muitos itens.

<!-- codigo: exemplos/GradeView.swift -->
**Arquivo:** [`exemplos/GradeView.swift`](exemplos/GradeView.swift)

```swift
import SwiftUI

struct GradeView: View {
    // adaptive: coloca quantas colunas couberem, com no mínimo 100 pontos.
    private let colunas = [GridItem(.adaptive(minimum: 100), spacing: 12)]
    private let cores: [Color] = [.red, .orange, .yellow, .green, .teal, .blue, .indigo, .purple, .pink]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: colunas, spacing: 12) {
                ForEach(0..<30, id: \.self) { indice in
                    Text("\(indice + 1)")
                        .font(.title2).bold()
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 100)
                        .background(cores[indice % cores.count].gradient, in: .rect(cornerRadius: 16))
                }
            }
            .padding()
        }
    }
}

#Preview {
    GradeView()
}
```
<!-- fim -->
<!-- telas: GradeView -->
<p align="center" class="telas">
  <img src="imagens/GradeView.png" alt="Tela do exemplo GradeView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É uma cartela de adesivos. Você diz o tamanho mínimo de cada adesivo, e o SwiftUI descobre quantos cabem por linha.

| Código | O que faz |
|---|---|
| `GridItem(.adaptive(minimum: 100))` | "Ponha quantas colunas couberem, cada uma com pelo menos 100 pontos." |
| `ScrollView` | Deixa o dedo rolar a tela. |
| `LazyVGrid` | Uma grade que cria só os quadrados que aparecem. |
| `ForEach(0..<30, id: \.self)` | Repete 30 vezes, de 0 a 29. O `id: \.self` usa o próprio número como identidade. |
| `indice + 1` | Mostra de 1 a 30, porque a contagem começa em 0. |
| `cores[indice % cores.count]` | O `%` dá o **resto da divisão**. Quando as 9 cores acabam, ele volta para a primeira. |
| `.gradient` | Dá um degradê suave à cor. |

**👣 O que acontece, em ordem:**

1. O índice 0 usa a cor 0, vermelho.
2. O índice 8 usa a cor 8, rosa.
3. O índice 9 dá resto 0 e volta ao vermelho.

**🧪 Experimente:** Mude `minimum: 100` para `60` e depois para `200`. Quantas colunas aparecem?

## Exercício

Desenhe no papel uma tela de clima: cidade, ícone grande, temperatura e a previsão de quatro dias no rodapé. Circule as pilhas e só depois programe.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. O fundo fica atrás de tudo: `ZStack`.
2. Na frente, os itens descem: `VStack`.
3. A previsão tem quatro dias lado a lado: `HStack`.
4. Um `Spacer()` empurra a previsão para o rodapé.
5. Cada dia tem o mesmo desenho: crie uma peça.

<!-- solucao: ClimaView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/ClimaView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/ClimaView.swift`](solucoes/ClimaView.swift)
<!-- fim -->

## Teste sua memória

1. Qual pilha coloca um item sobre o outro?
2. O que `Spacer()` faz?
3. Para que serve "Lazy" em `LazyVGrid`?

### Respostas
1. `ZStack`.
2. Ocupa o espaço livre e empurra os vizinhos.
3. Cria os itens só quando são necessários.

**Parabéns, você terminou o nível iniciante!** Antes de seguir, refaça a tela de clima sem olhar o código.
