# Módulo 14: Testes, erros e desempenho

**Nível:** avançado · **Tempo sugerido:** 5 a 7 horas · **Pré-requisito:** módulo 09

## 1. Testes automáticos

Um teste é um código que confere outro código. Você muda algo, aperta `⌘ U` e descobre em segundos se quebrou alguma coisa.

![Preparar, executar, conferir](imagens/teste.svg)

Comece pelas **regras**, não pelas telas. Esta é a regra do projeto final que conta dias seguidos:

<!-- codigo: ../../5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmo/Regras/Sequencia.swift -->
**Arquivo:** [`5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmo/Regras/Sequencia.swift`](../../5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmo/Regras/Sequencia.swift)

```swift
import Foundation

/// Regras puras, sem tela e sem banco. Por isso são fáceis de testar.
enum Sequencia {
    /// Dias seguidos até hoje. Se hoje ainda não foi feito, conta até ontem.
    static func atual(_ dias: [Date], hoje: Date = .now, calendario: Calendar = .current) -> Int {
        let feitos = Set(dias.map { calendario.startOfDay(for: $0) })
        var dia = calendario.startOfDay(for: hoje)

        if !feitos.contains(dia) {
            dia = anterior(a: dia, calendario)
        }

        var total = 0
        while feitos.contains(dia) {
            total += 1
            dia = anterior(a: dia, calendario)
        }
        return total
    }

    /// Os últimos 7 dias, do mais antigo para o mais novo.
    static func ultimaSemana(ate hoje: Date = .now, calendario: Calendar = .current) -> [Date] {
        let inicio = calendario.startOfDay(for: hoje)
        return (0..<7).reversed().compactMap {
            calendario.date(byAdding: .day, value: -$0, to: inicio)
        }
    }

    private static func anterior(a dia: Date, _ calendario: Calendar) -> Date {
        calendario.date(byAdding: .day, value: -1, to: dia)!
    }
}
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você risca no calendário cada dia em que leu. Para saber sua sequência, põe o dedo em hoje e anda para trás enquanto houver risco. Achou um dia em branco? Pare de contar.

| Código | O que faz |
|---|---|
| `enum Sequencia` | Aqui o `enum` é só uma caixa com nome para guardar funções. |
| `static func` | Uma função da própria caixa. Usamos com `Sequencia.atual(...)`. |
| `calendario.startOfDay(for: $0)` | Zera a hora. Assim, 9h e 22h do mesmo dia viram o mesmo dia. |
| `Set(...)` | Tira dias repetidos e responde rápido "este dia está aqui?". |
| `if !feitos.contains(dia)` | "Se hoje ainda não foi marcado, comece a contar por ontem." |
| `while feitos.contains(dia)` | "**Enquanto** o dia estiver marcado, repita." |
| `total += 1` | Mais um dia na conta. |
| `calendario.date(byAdding: .day, value: -1, ...)` | Volta um dia, do jeito certo, até em troca de mês. |
| `(0..<7).reversed()` | Os números de 6 a 0, de trás para a frente. |
| `compactMap` | Transforma cada item e descarta os vazios (`nil`). |

**👣 O que acontece, em ordem:**

1. Dias marcados: hoje, ontem e três dias atrás.
2. Hoje está marcado: total 1.
3. Ontem está marcado: total 2.
4. Anteontem não está: o `while` para.
5. A resposta é 2.

**🧪 Experimente:** Desenhe um calendário no papel, risque cinco dias e faça o papel do computador.

E estes são os testes, escritos com **Swift Testing**:

<!-- codigo: ../../5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmoTests/SequenciaTests.swift -->
**Arquivo:** [`5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmoTests/SequenciaTests.swift`](../../5-projeto-final/modulo-18-meu-ritmo/app/MeuRitmoTests/SequenciaTests.swift)

```swift
import Foundation
import Testing
@testable import MeuRitmo

@MainActor
struct SequenciaTests {
    // Data e fuso fixos: o teste dá o mesmo resultado em qualquer dia e lugar.
    private let calendario: Calendar = {
        var calendario = Calendar(identifier: .gregorian)
        calendario.timeZone = TimeZone(identifier: "America/Sao_Paulo")!
        return calendario
    }()

    private var hoje: Date {
        calendario.date(from: DateComponents(year: 2026, month: 3, day: 2, hour: 9))!
    }

    private func dias(_ atras: [Int]) -> [Date] {
        atras.map { calendario.date(byAdding: .day, value: -$0, to: hoje)! }
    }

    @Test("Conta os dias seguidos", arguments: [
        ([], 0),              // nada feito
        ([0], 1),             // só hoje
        ([0, 1, 2], 3),       // três dias seguidos
        ([1, 2], 2),          // hoje ainda está em aberto
        ([2, 3], 0),          // ontem falhou: a sequência quebrou
        ([0, 1, 3, 4], 2),    // um buraco no meio
        ([0, 0, 1], 2),       // dia repetido conta uma vez
    ])
    func contaSequencia(atras: [Int], esperado: Int) {
        #expect(Sequencia.atual(dias(atras), hoje: hoje, calendario: calendario) == esperado)
    }

    @Test("A semana tem 7 dias e termina hoje")
    func semana() {
        let semana = Sequencia.ultimaSemana(ate: hoje, calendario: calendario)
        #expect(semana.count == 7)
        #expect(semana.last == calendario.startOfDay(for: hoje))
    }

    @Test("Marcar duas vezes volta ao início")
    func alternar() {
        let habito = Habito(nome: "Ler")
        habito.alternar(hoje, calendario: calendario)
        #expect(habito.feito(em: hoje, calendario: calendario))
        habito.alternar(hoje, calendario: calendario)
        #expect(!habito.feito(em: hoje, calendario: calendario))
    }
}
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um teste é a prova com gabarito. Você já sabe a resposta certa e confere se a função chega nela.

| Código | O que faz |
|---|---|
| `import Testing` | Abre a caixa de peças de teste. |
| `@testable import MeuRitmo` | Deixa o teste enxergar o código do app. |
| `@MainActor` | Roda na mesma linha principal que o app usa. |
| `TimeZone(identifier: ...)` | Fixa o fuso, para o teste valer em qualquer lugar do mundo. |
| `arguments: [ ... ]` | A lista de perguntas e respostas. O teste roda uma vez para cada par. |
| `([0, 1, 2], 3)` | "Feito hoje, ontem e anteontem: a resposta deve ser 3." |
| `#expect(a == b)` | Confere. Se for diferente, o teste fica vermelho. |

**👣 O que acontece, em ordem:**

1. O teste cria uma data fixa.
2. Monta os dias de cada linha.
3. Chama a função.
4. Compara com o gabarito.
5. Verde se acertou, vermelho se errou.

**🧪 Experimente:** Troque um dos números esperados por um errado, aperte `⌘ U` e leia a mensagem.

- `@Test` marca um teste. `#expect` confere um resultado.
- `arguments` repete o teste com vários valores.
- A função recebe `hoje` por parâmetro. Se usasse a data atual, o teste mudaria a cada dia.

## 2. Encontrar um erro

1. **Reproduza:** descubra os passos exatos.
2. **Leia** a mensagem vermelha inteira. A primeira costuma ser a causa.
3. **Pause:** clique no número da linha para criar um *breakpoint* e execute.
4. **Investigue:** no console, digite `po nomeDaVariavel`.
5. **Corrija** uma coisa por vez.
6. **Crie um teste** para o erro não voltar.

| Mensagem | Causa provável |
|---|---|
| `Unexpectedly found nil` | Um `!` em um opcional vazio |
| `Index out of range` | Posição que não existe na lista |
| `No Observable object of type ... found` | Faltou `.environment(...)` |
| `Unable to type-check this expression in reasonable time` | `body` grande demais: divida em views menores |

Para saber por que uma tela foi redesenhada, coloque isto no início do `body`, só durante a investigação:

```swift
let _ = Self._printChanges()
```

## 3. Desempenho

- Teste no modo **Release** e em um iPhone real. O simulador engana.
- Use `List` ou `LazyVStack` para muitos itens.
- Não ordene nem filtre listas enormes dentro do `body`.
- Meça antes de mexer: **Product → Profile** (`⌘ I`) abre o **Instruments**.

## 4. Git: seu botão de desfazer

```bash
git init
git add .
git commit -m "Primeira versão"
```

Faça um commit a cada pequena parte que funciona.

## Exercício

Abra o projeto final e crie um teste: a pessoa marcou só o dia de ontem. A sequência deve ser 1. Depois troque o valor esperado por 2 e veja como o teste falha.

**Solução:** acrescente `([1], 1),` à lista de `arguments`.

## Teste sua memória

1. O que testar primeiro?
2. Para que serve um breakpoint?

### Respostas
1. As regras, que não dependem de tela.
2. Pausar o app em uma linha para ver os valores.

**Parabéns, você terminou o nível avançado!** Agora falta levar seu app ao mundo.
