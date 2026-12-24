# Módulo 12: Animações, gestos e gráficos

**Nível:** avançado · **Tempo sugerido:** 5 a 7 horas · **Pré-requisito:** módulo 06

Uma boa animação **explica** o que mudou. Se só enfeita, retire.

## 1. Animar uma mudança de estado

Você muda o estado dentro de `withAnimation`, e o SwiftUI cria os quadros do meio.

<!-- codigo: exemplos/AnimacaoView.swift -->
**Arquivo:** [`exemplos/AnimacaoView.swift`](exemplos/AnimacaoView.swift)

```swift
import SwiftUI

struct AnimacaoView: View {
    @State private var aberto: Bool

    init(aberto: Bool = false) {
        _aberto = State(initialValue: aberto)
    }

    var body: some View {
        VStack(spacing: 32) {
            RoundedRectangle(cornerRadius: aberto ? 100 : 24)
                .fill(aberto ? Color.orange.gradient : Color.blue.gradient)
                .frame(width: aberto ? 200 : 120, height: aberto ? 200 : 120)
                .rotationEffect(.degrees(aberto ? 180 : 0))

            if aberto {
                Text("Surpresa!")
                    .font(.title)
                    .transition(.scale.combined(with: .opacity))
            }

            Button(aberto ? "Fechar" : "Abrir") {
                // Tudo que mudar aqui dentro será animado.
                withAnimation(.bouncy) { aberto.toggle() }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    AnimacaoView()
}
```
<!-- fim -->
<!-- telas: AnimacaoView, AnimacaoView-aberto -->
<p align="center" class="telas">
  <img src="imagens/AnimacaoView.png" alt="Tela do exemplo AnimacaoView no iPhone" width="230">
  <img src="imagens/AnimacaoView-aberto.png" alt="Tela do exemplo AnimacaoView-aberto no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Em um desenho animado, o artista faz o começo e o fim, e alguém desenha os quadros do meio. Aqui, quem desenha o meio é o SwiftUI.

| Código | O que faz |
|---|---|
| `aberto ? 200 : 120` | O tamanho depende do estado: aberto é grande, fechado é pequeno. |
| `.rotationEffect(.degrees(...))` | Gira. 180 graus é meia-volta. |
| `if aberto { Text(...) }` | O texto só existe quando está aberto. |
| `.transition(.scale.combined(with: .opacity))` | Como o texto entra e sai: crescendo e aparecendo. |
| `withAnimation(.bouncy)` | "Anime tudo que mudar aqui dentro, com um pulinho." |
| `aberto.toggle()` | Troca sim por não, e não por sim. |

**👣 O que acontece, em ordem:**

1. Você toca em Abrir.
2. `aberto` vira `true`.
3. Mudam tamanho, cor, cantos e giro.
4. O SwiftUI cria os quadros do meio.
5. O quadrado azul vira círculo laranja.

**🧪 Experimente:** Troque `.bouncy` por `.easeInOut(duration: 2)`. Dá para ver melhor os quadros do meio?

| Curva | Sensação |
|---|---|
| `.easeInOut` | Suave e neutra |
| `.spring` | Natural, como uma mola |
| `.bouncy` | Divertida |
| `.snappy` | Rápida e firme |

## 2. Gestos

<!-- codigo: exemplos/ArrastarView.swift -->
**Arquivo:** [`exemplos/ArrastarView.swift`](exemplos/ArrastarView.swift)

```swift
import SwiftUI

struct ArrastarView: View {
    @State private var deslocamento = CGSize.zero

    var body: some View {
        VStack(spacing: 40) {
            Text("Arraste o cartão").font(.title2)

            RoundedRectangle(cornerRadius: 24)
                .fill(.purple.gradient)
                .frame(width: 200, height: 280)
                .overlay {
                    Image(systemName: "hand.draw.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.white)
                }
                .offset(deslocamento)
                .rotationEffect(.degrees(deslocamento.width / 15))
                .gesture(
                    DragGesture()
                        .onChanged { deslocamento = $0.translation }
                        .onEnded { _ in
                            withAnimation(.spring) { deslocamento = .zero }
                        }
                )
        }
    }
}

#Preview {
    ArrastarView()
}
```
<!-- fim -->
<!-- telas: ArrastarView -->
<p align="center" class="telas">
  <img src="imagens/ArrastarView.png" alt="Tela do exemplo ArrastarView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O cartão está preso por um elástico. Você puxa, ele vem. Você solta, ele volta.

| Código | O que faz |
|---|---|
| `CGSize.zero` | Uma dupla de números, largura e altura, começando em 0 e 0. |
| `.overlay { }` | Coloca o ícone por cima do cartão. |
| `.offset(deslocamento)` | Desenha o cartão longe do lugar original. |
| `width / 15` | Quanto mais longe, mais ele inclina. Dividir por 15 deixa suave. |
| `DragGesture()` | Percebe o dedo arrastando. |
| `.onChanged` | Acontece várias vezes, enquanto o dedo se move. |
| `$0.translation` | Quanto o dedo andou desde o começo. |
| `.onEnded` | Acontece uma vez, quando o dedo solta. |

**👣 O que acontece, em ordem:**

1. O dedo anda 50 para a direita.
2. `deslocamento` vira 50.
3. O cartão acompanha e inclina um pouco.
4. O dedo solta.
5. O valor volta a zero com efeito de mola.

**🧪 Experimente:** Faça o cartão ficar onde você soltou. Dica: apague a linha do `withAnimation`.

Um gesto escondido precisa de alternativa visível, como um botão. Nem todos conseguem arrastar.

## 3. Gráficos com Swift Charts

<!-- codigo: exemplos/GraficoView.swift -->
**Arquivo:** [`exemplos/GraficoView.swift`](exemplos/GraficoView.swift)

```swift
import Charts
import SwiftUI

struct VendaDoDia: Identifiable {
    let dia: String
    let valor: Double
    var id: String { dia }
}

struct GraficoView: View {
    private let vendas = [
        VendaDoDia(dia: "Seg", valor: 120), VendaDoDia(dia: "Ter", valor: 180),
        VendaDoDia(dia: "Qua", valor: 90), VendaDoDia(dia: "Qui", valor: 210),
        VendaDoDia(dia: "Sex", valor: 260),
    ]

    var body: some View {
        VStack(alignment: .leading) {
            Text("Vendas da semana").font(.title2).bold()

            Chart {
                ForEach(vendas) { venda in
                    BarMark(x: .value("Dia", venda.dia), y: .value("Vendas", venda.valor))
                        .foregroundStyle(.teal.gradient)
                        .cornerRadius(6)
                }
                RuleMark(y: .value("Meta", 150))
                    .lineStyle(StrokeStyle(dash: [6]))
                    .foregroundStyle(.red)
                    .annotation(position: .top, alignment: .leading) {
                        Text("Meta").font(.caption).foregroundStyle(.red)
                    }
            }
            .frame(height: 300)
        }
        .padding()
    }
}

#Preview {
    GraficoView()
}
```
<!-- fim -->
<!-- telas: GraficoView -->
<p align="center" class="telas">
  <img src="imagens/GraficoView.png" alt="Tela do exemplo GraficoView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Cada dia é uma torre de blocos. Vendeu mais, torre mais alta. A linha vermelha é a marca que você quer alcançar.

| Código | O que faz |
|---|---|
| `import Charts` | Abre a caixa de peças de gráficos. |
| `var id: String { dia }` | Usa o nome do dia como identidade. |
| `Chart { }` | A folha quadriculada do gráfico. |
| `BarMark(x: ..., y: ...)` | Uma barra. `x` é a posição para o lado e `y` é a altura. |
| `.value("Dia", venda.dia)` | Um nome para a informação e o valor dela. |
| `RuleMark(y: ...)` | Uma linha reta na altura 150. |
| `StrokeStyle(dash: [6])` | Deixa a linha tracejada. |
| `.annotation` | Um bilhete colado na linha. |

**👣 O que acontece, em ordem:**

1. O `ForEach` passa pelos cinco dias.
2. Cada um vira uma barra.
3. O `Chart` escolhe a escala sozinho.
4. A linha da meta é desenhada por cima.

**🧪 Experimente:** Troque `BarMark` por `LineMark` e apague o `.cornerRadius(6)`.

Troque `BarMark` por `LineMark` ou `PointMark` para ver outros tipos.

## 4. Desenhar suas formas

<!-- codigo: exemplos/AnelView.swift -->
**Arquivo:** [`exemplos/AnelView.swift`](exemplos/AnelView.swift)

```swift
import SwiftUI

struct AnelView: View {
    let progresso: Double // de 0 a 1

    var body: some View {
        ZStack {
            Circle().stroke(.green.opacity(0.2), lineWidth: 24)
            Circle()
                .trim(from: 0, to: progresso)
                .stroke(.green, style: StrokeStyle(lineWidth: 24, lineCap: .round))
                .rotationEffect(.degrees(-90)) // começa no topo
            Text(progresso, format: .percent.precision(.fractionLength(0)))
                .font(.largeTitle).bold()
        }
        .frame(width: 220, height: 220)
    }
}

#Preview {
    AnelView(progresso: 0.7)
}
```
<!-- fim -->
<!-- telas: AnelView -->
<p align="center" class="telas">
  <img src="imagens/AnelView.png" alt="Tela do exemplo AnelView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma pista de corrida redonda. Primeiro você pinta a pista toda de clarinho. Depois pinta por cima só o pedaço já percorrido.

| Código | O que faz |
|---|---|
| `Circle().stroke(...)` | Desenha só o contorno do círculo. |
| `.trim(from: 0, to: progresso)` | Mostra um pedaço. De 0 a 0,7 é 70% da volta. |
| `lineCap: .round` | Deixa a ponta do traço arredondada. |
| `.rotationEffect(.degrees(-90))` | O círculo começa à direita. Girar um quarto de volta para trás faz começar no topo. |
| `.percent` | Mostra 0,7 como 70%. |

**👣 O que acontece, em ordem:**

1. Desenha a pista clara.
2. Corta o segundo círculo em 70%.
3. Gira para começar no topo.
4. Escreve 70% no centro.

**🧪 Experimente:** Teste com `0.25` e `1.0`. Metade da volta seria qual número?

> **Respeite a pessoa:** algumas sentem enjoo com movimento. Leia `@Environment(\.accessibilityReduceMotion)` e reduza as animações grandes quando for `true`.

## Exercício

Crie um botão de curtir: o coração enche, muda de cor e cresce com uma mola.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Guarde `curtiu` em `@State`, começando em `false`.
2. Troque `heart` por `heart.fill` com `? :`.
3. Faça o mesmo com a cor e o `.scaleEffect`.
4. Coloque o `toggle()` dentro de `withAnimation`.

<!-- solucao: CurtirView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/CurtirView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/CurtirView.swift`](solucoes/CurtirView.swift)
<!-- fim -->

## Teste sua memória

1. O que `withAnimation` anima?
2. Qual cuidado tomar com gestos?

### Respostas
1. As mudanças visuais causadas pelo estado alterado dentro dele.
2. Oferecer outro caminho, como um botão.
