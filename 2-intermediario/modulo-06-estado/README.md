# Módulo 06: Estado, o coração do SwiftUI

**Nível:** intermediário · **Tempo sugerido:** 6 a 8 horas · **Pré-requisito:** módulo 05

Se você for estudar um módulo duas vezes, que seja este.

> **Regra de ouro:** a tela é o resultado do estado. Você muda o **valor**, e o SwiftUI redesenha a tela.

![Ciclo: toque, estado muda, body roda, tela atualiza](imagens/ciclo.svg)

## 1. @State

Uma `struct` não pode alterar as próprias propriedades dentro do `body`. `@State` pede ao SwiftUI para guardar o valor e observar as mudanças. Use sempre com `private`.

<!-- codigo: exemplos/ContadorView.swift -->
**Arquivo:** [`exemplos/ContadorView.swift`](exemplos/ContadorView.swift)

```swift
import SwiftUI

struct ContadorView: View {
    @State private var total: Int

    init(total: Int = 0) {
        _total = State(initialValue: total)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("\(total)")
                .font(.system(size: 90, weight: .bold))
                .foregroundStyle(total < 0 ? .red : .primary)

            HStack(spacing: 16) {
                Button("Menos", systemImage: "minus") { total -= 1 }
                Button("Mais", systemImage: "plus") { total += 1 }
            }
            .buttonStyle(.borderedProminent)

            Button("Zerar") { total = 0 }
                .disabled(total == 0)
        }
    }
}

#Preview {
    ContadorView()
}
```
<!-- fim -->
<!-- telas: ContadorView, ContadorView-depois -->
<p align="center" class="telas">
  <img src="imagens/ContadorView.png" alt="Tela do exemplo ContadorView no iPhone" width="230">
  <img src="imagens/ContadorView-depois.png" alt="Tela do exemplo ContadorView-depois no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um placar de jogo. Alguém aperta o botão, o número guardado muda, e o placar mostra o número novo sem ninguém reescrever à mão.

| Código | O que faz |
|---|---|
| `@State` | Pede ao SwiftUI: "guarde este valor e me avise quando ele mudar". |
| `private` | Só esta tela pode mexer nele. |
| `init(total: Int = 0)` | A preparação da tela. Aqui serve para escolher o número inicial. |
| `_total = State(initialValue: total)` | O `_` acessa o "guardador" do estado para colocar o primeiro valor. |
| `total < 0 ? .red : .primary` | Uma pergunta curta: "é menor que zero? Se sim, vermelho; se não, cor normal". |
| `total -= 1` | Tira 1. É igual a `total = total - 1`. |
| `total += 1` | Soma 1. |
| `.disabled(total == 0)` | Desliga o botão Zerar quando já está em zero. |

**👣 O que acontece, em ordem:**

1. A tela mostra 0.
2. Você toca em Mais.
3. `total` vira 1.
4. O SwiftUI lê o `body` de novo.
5. O texto mostra 1 e o botão Zerar acorda.

**🧪 Experimente:** Crie um botão que soma 10. Depois impeça o número de ficar negativo.

O `init` só existe para a segunda imagem começar em 7. No dia a dia, `@State private var total = 0` basta.

## 2. O símbolo $

- `nome` **lê** o valor.
- `$nome` entrega uma ligação para **ler e escrever**. Os controles precisam dela.

<!-- codigo: exemplos/ControlesView.swift -->
**Arquivo:** [`exemplos/ControlesView.swift`](exemplos/ControlesView.swift)

```swift
import SwiftUI

struct ControlesView: View {
    @State private var nome = "Ana"
    @State private var notificacoes = true
    @State private var volume = 0.6
    @State private var quantidade = 2
    @State private var tamanho = "M"

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            // O $ entrega o acesso de leitura E escrita ao controle.
            TextField("Seu nome", text: $nome)
                .textFieldStyle(.roundedBorder)

            Toggle("Receber notificações", isOn: $notificacoes)

            Text("Volume: \(Int(volume * 100))%")
            Slider(value: $volume)

            Stepper("Quantidade: \(quantidade)", value: $quantidade, in: 1...10)

            Picker("Tamanho", selection: $tamanho) {
                ForEach(["P", "M", "G"], id: \.self) { Text($0) }
            }
            .pickerStyle(.segmented)

            Divider()
            Text("Resumo: \(nome), \(quantidade) peça(s), tamanho \(tamanho)")
                .bold()
        }
        .padding()
    }
}

#Preview {
    ControlesView()
}
```
<!-- fim -->
<!-- telas: ControlesView -->
<p align="center" class="telas">
  <img src="imagens/ControlesView.png" alt="Tela do exemplo ControlesView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Os controles são os botões de um videogame. Cada um está ligado por um fio a um pote. O `$` é o fio: ele leva o valor nos dois sentidos.

| Código | O que faz |
|---|---|
| `TextField("Seu nome", text: $nome)` | Um lugar para digitar. O que você digita vai para `nome`. |
| `Toggle(isOn: $notificacoes)` | Uma chave de liga e desliga: `true` ou `false`. |
| `Slider(value: $volume)` | Uma barra para arrastar, de 0 a 1. |
| `Int(volume * 100)` | Transforma 0,6 em 60, sem vírgula. |
| `Stepper(..., in: 1...10)` | Botões − e +. O número fica entre 1 e 10. |
| `Picker(selection: $tamanho)` | Escolhe uma opção da lista. |
| `.pickerStyle(.segmented)` | Mostra as opções lado a lado. |
| `Divider()` | Desenha uma linha fina de separação. |

**👣 O que acontece, em ordem:**

1. Você arrasta a barra.
2. O `$volume` grava o valor novo.
3. A tela é refeita.
4. O texto "Volume" e a barra mostram a mesma coisa.

**🧪 Experimente:** Tire o `$` de `$nome` e leia o erro. O controle precisa do fio, não só do valor.

## 3. @Binding: emprestar o valor para outra view

![O pai guarda o valor com State e empresta com Binding](imagens/binding.svg)

<!-- codigo: exemplos/LampadaView.swift -->
**Arquivo:** [`exemplos/LampadaView.swift`](exemplos/LampadaView.swift)

```swift
import SwiftUI

// O filho não é dono do valor: ele recebe uma ligação (@Binding).
struct Interruptor: View {
    @Binding var ligado: Bool

    var body: some View {
        Button(ligado ? "Apagar" : "Acender") {
            ligado.toggle()
        }
        .buttonStyle(.borderedProminent)
    }
}

// O pai é o dono do valor (@State).
struct LampadaView: View {
    @State private var acesa: Bool

    init(acesa: Bool = false) {
        _acesa = State(initialValue: acesa)
    }

    var body: some View {
        VStack(spacing: 40) {
            Image(systemName: acesa ? "lightbulb.fill" : "lightbulb")
                .font(.system(size: 120))
                .foregroundStyle(acesa ? .yellow : .gray)

            Interruptor(ligado: $acesa)
        }
    }
}

#Preview {
    LampadaView()
}
```
<!-- fim -->
<!-- telas: LampadaView, LampadaView-acesa -->
<p align="center" class="telas">
  <img src="imagens/LampadaView.png" alt="Tela do exemplo LampadaView no iPhone" width="230">
  <img src="imagens/LampadaView-acesa.png" alt="Tela do exemplo LampadaView-acesa no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O pai tem uma lâmpada. Ele dá ao filho um **interruptor ligado a ela por um fio**. O filho não leva a lâmpada embora: só aperta.

| Código | O que faz |
|---|---|
| `@Binding var ligado: Bool` | "Recebo um fio ligado ao valor de outra pessoa." |
| `ligado.toggle()` | Inverte: ligado vira desligado, e desligado vira ligado. |
| `ligado ? "Apagar" : "Acender"` | Se está ligada, o botão diz "Apagar". Senão, "Acender". |
| `@State private var acesa` | O valor de verdade mora no pai. |
| `Interruptor(ligado: $acesa)` | O pai entrega o fio. Por isso o `$`. |

**👣 O que acontece, em ordem:**

1. Você toca no botão do filho.
2. O filho muda `ligado`.
3. Pelo fio, muda `acesa` no pai.
4. O pai redesenha a lâmpada acesa.
5. O botão do filho passa a dizer "Apagar".

**🧪 Experimente:** Coloque dois `Interruptor` na tela, com o mesmo `$acesa`. O que acontece quando você toca em um deles?

## 4. Não guarde o que pode ser calculado

<!-- codigo: exemplos/GorjetaView.swift -->
**Arquivo:** [`exemplos/GorjetaView.swift`](exemplos/GorjetaView.swift)

```swift
import SwiftUI

struct GorjetaView: View {
    @State private var conta = 120.0
    @State private var porcentagem = 10
    @State private var pessoas = 2

    // Não precisa de @State: é calculado a partir dos outros valores.
    private var porPessoa: Double {
        conta * (1 + Double(porcentagem) / 100) / Double(pessoas)
    }

    var body: some View {
        Form {
            Section("Conta") {
                TextField("Valor", value: $conta, format: .currency(code: "BRL"))
                    .keyboardType(.decimalPad)
                Stepper("\(pessoas) pessoa(s)", value: $pessoas, in: 1...20)
            }

            Section("Gorjeta") {
                Picker("Gorjeta", selection: $porcentagem) {
                    ForEach([0, 10, 12, 15], id: \.self) { Text("\($0)%") }
                }
                .pickerStyle(.segmented)
            }

            Section("Cada um paga") {
                Text(porPessoa, format: .currency(code: "BRL"))
                    .font(.largeTitle).bold()
            }
        }
    }
}

#Preview {
    GorjetaView()
}
```
<!-- fim -->
<!-- telas: GorjetaView -->
<p align="center" class="telas">
  <img src="imagens/GorjetaView.png" alt="Tela do exemplo GorjetaView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É a conta da lanchonete. Você sabe o valor, a gorjeta e quantos amigos foram. O "cada um paga" sai da conta, então não precisa ser guardado.

| Código | O que faz |
|---|---|
| `private var porPessoa: Double { ... }` | Faz a conta sempre que a tela precisa. |
| `Double(porcentagem) / 100` | Transforma 10 em 0,10. |
| `1 + ...` | O 1 é a conta inteira. 1,10 significa "a conta mais 10%". |
| `Form` | Arruma os controles como nos Ajustes do iPhone. |
| `Section("Conta")` | Um grupo com título. |
| `.keyboardType(.decimalPad)` | Abre o teclado de números. |

**👣 O que acontece, em ordem:**

1. A conta é 120 e a gorjeta é 10%.
2. 120 × 1,10 = 132.
3. 132 ÷ 2 pessoas = 66.
4. A tela mostra R$ 66,00.

**🧪 Experimente:** Acrescente 20% às opções. Calcule no papel quanto cada um paga e confira.

Se `porPessoa` fosse `@State`, você teria de lembrar de atualizá-lo em todo lugar. Uma hora esqueceria.

## Qual usar?

| Situação | Use |
|---|---|
| O valor pertence a esta view e muda | `@State private var` |
| O valor é do pai e eu preciso alterar | `@Binding var` |
| O valor é do pai e eu só leio | `let` |
| O valor vem de outros valores | Propriedade calculada |

## Exercício

Crie um semáforo: três círculos, só um aceso, e um botão que passa para a próxima luz. Use `enum`.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Existem só três luzes: `enum`.
2. Guarde a luz acesa em `@State`.
3. Desenhe três círculos. O aceso tem opacidade 1 e os outros têm 0,2.
4. Crie `proxima`, com um `switch` que diz quem vem depois.

<!-- solucao: SemaforoView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/SemaforoView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/SemaforoView.swift`](solucoes/SemaforoView.swift)
<!-- fim -->

## Teste sua memória

1. O que acontece quando um `@State` muda?
2. Quando usar `@Binding`?
3. Qual a diferença entre `nome` e `$nome`?

### Respostas
1. O SwiftUI executa o `body` de novo e atualiza a tela.
2. Quando a view filha precisa alterar um valor que pertence ao pai.
3. `nome` é o valor; `$nome` é a ligação que permite ler e escrever.
