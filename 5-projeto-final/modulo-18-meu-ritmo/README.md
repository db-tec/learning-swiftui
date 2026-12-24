# Módulo 18: Projeto final, do zero à App Store

**Nível:** projeto final · **Tempo sugerido:** 3 a 4 semanas · **Pré-requisito:** módulos 01 a 15 e 17

Você vai construir o **Meu Ritmo**, um app de hábitos. Ele junta tudo o que você estudou.

![Telas: Hoje, Progresso e Novo hábito](imagens/telas.png)

## O que está pronto nesta pasta

| Pasta | Conteúdo |
|---|---|
| `app/` | Projeto do Xcode completo, com testes |
| `site/` | Site, privacidade e suporte |
| `loja/` | Textos, capturas e lista de conferência |

> **Como estudar:** crie **seu próprio projeto** e siga as etapas. Consulte a pasta `app/` quando travar ou para comparar. Só ler o código pronto ensina pouco.

## Etapa 1: planejar

**Problema:** a pessoa quer criar hábitos, mas esquece e desanima.

**Primeira versão:** criar, editar e apagar hábitos; marcar o dia; ver a sequência; ver a semana; receber um lembrete.

**Fica para depois:** contas, sincronização, widget, Apple Watch.

Dizer "não" agora é o que permite publicar.

![Mapa de telas do app](imagens/mapa.svg)

## Etapa 2: criar o projeto

1. **File → New → Project → iOS → App**.
2. Nome `MeuRitmo`, Interface **SwiftUI**, Storage **SwiftData**, Testing **Swift Testing**.
3. Crie os grupos `Modelos`, `Regras`, `Servicos` e `Telas`.
4. Faça o primeiro commit.

## Etapa 3: o modelo (módulos 03 e 10)

<!-- codigo: app/MeuRitmo/Modelos/Habito.swift -->
**Arquivo:** [`app/MeuRitmo/Modelos/Habito.swift`](app/MeuRitmo/Modelos/Habito.swift)

```swift
import SwiftData
import SwiftUI

@Model
final class Habito {
    var nome: String
    var icone: String
    var cor: CorDoHabito
    var criadoEm: Date
    var diasFeitos: [Date]

    init(nome: String, icone: String = "star.fill", cor: CorDoHabito = .azul,
         criadoEm: Date = .now, diasFeitos: [Date] = []) {
        self.nome = nome
        self.icone = icone
        self.cor = cor
        self.criadoEm = criadoEm
        self.diasFeitos = diasFeitos
    }

    func feito(em dia: Date, calendario: Calendar = .current) -> Bool {
        diasFeitos.contains { calendario.isDate($0, inSameDayAs: dia) }
    }

    /// Marca o dia se estiver livre; desmarca se já estava feito.
    func alternar(_ dia: Date = .now, calendario: Calendar = .current) {
        if feito(em: dia, calendario: calendario) {
            diasFeitos.removeAll { calendario.isDate($0, inSameDayAs: dia) }
        } else {
            diasFeitos.append(dia)
        }
    }
}

enum CorDoHabito: String, Codable, CaseIterable {
    case azul, verde, laranja, rosa, roxo

    var color: Color {
        switch self {
        case .azul: .blue
        case .verde: .green
        case .laranja: .orange
        case .rosa: .pink
        case .roxo: .purple
        }
    }
}
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** A ficha de cada hábito, com nome, desenho, cor e um calendário com os dias riscados.

| Código | O que faz |
|---|---|
| `@Model` | Esta ficha pode ser guardada no armário do SwiftData. |
| `var diasFeitos: [Date]` | A lista de dias em que o hábito foi feito. |
| `self.nome = nome` | `self.nome` é o da ficha. `nome` é o que chegou agora. |
| `diasFeitos.contains { ... }` | "Existe algum dia igual a este na lista?" |
| `isDate(_, inSameDayAs:)` | Compara só o dia, sem ligar para a hora. |
| `func alternar` | Se estava marcado, desmarca. Se não estava, marca. |
| `removeAll { ... }` | Remove todos que passam no teste. |
| `///` | Um bilhete especial, que o Xcode mostra como ajuda. |
| `enum CorDoHabito: String, Codable` | As cores permitidas. `String` e `Codable` deixam guardar no banco. |
| `CaseIterable` | Permite percorrer todas as cores com `allCases`. |

**👣 O que acontece, em ordem:**

1. Você toca no hábito.
2. `alternar` pergunta: "hoje já está feito?".
3. Se não está, coloca hoje na lista.
4. Tocando de novo, tira.

**🧪 Experimente:** Acrescente a cor `amarelo`. Quais dois lugares o Xcode pede para você completar?

Guardamos os **dias feitos**, não a sequência. A sequência é calculada, então nunca fica desatualizada.

## Etapa 4: a regra e os testes (módulo 14)

<!-- codigo: app/MeuRitmo/Regras/Sequencia.swift -->
**Arquivo:** [`app/MeuRitmo/Regras/Sequencia.swift`](app/MeuRitmo/Regras/Sequencia.swift)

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

Repare em um detalhe de cuidado com a pessoa: se ela ainda não marcou hoje, a sequência **não** zera. O dia não acabou.

Os testes estão em `app/MeuRitmoTests/SequenciaTests.swift`. Aperte `⌘ U`.

## Etapa 5: a entrada do app (módulos 08 e 10)

<!-- codigo: app/MeuRitmo/MeuRitmoApp.swift -->
**Arquivo:** [`app/MeuRitmo/MeuRitmoApp.swift`](app/MeuRitmo/MeuRitmoApp.swift)

```swift
import SwiftData
import SwiftUI

@main
struct MeuRitmoApp: App {
    private let container: ModelContainer

    init() {
        #if DEBUG
        if CommandLine.arguments.contains("-demo") {
            container = .demonstracao
            return
        }
        #endif
        do {
            container = try ModelContainer(for: Habito.self)
        } catch {
            fatalError("Não foi possível abrir o banco: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            PrincipalView()
        }
        .modelContainer(container)
    }
}

struct PrincipalView: View {
    @State private var aba = UserDefaults.standard.string(forKey: "aba") ?? "hoje"

    var body: some View {
        TabView(selection: $aba) {
            Tab("Hoje", systemImage: "checkmark.circle", value: "hoje") { HojeView() }
            Tab("Progresso", systemImage: "chart.bar", value: "progresso") { ProgressoView() }
            Tab("Ajustes", systemImage: "gearshape", value: "ajustes") { AjustesView() }
        }
    }
}

#if DEBUG
extension ModelContainer {
    /// Dados de mentira, só na memória, para previews e capturas de tela.
    static var demonstracao: ModelContainer {
        let container = try! ModelContainer(for: Habito.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        func dias(_ atras: [Int]) -> [Date] {
            atras.map { Calendar.current.date(byAdding: .day, value: -$0, to: .now)! }
        }
        let habitos = [
            Habito(nome: "Beber água", icone: "drop.fill", cor: .azul, diasFeitos: dias([0, 1, 2, 3, 4, 5, 6])),
            Habito(nome: "Ler 10 páginas", icone: "book.fill", cor: .laranja, diasFeitos: dias([0, 1, 2, 4, 6])),
            Habito(nome: "Caminhar", icone: "figure.walk", cor: .verde, diasFeitos: dias([1, 2, 3, 5])),
            Habito(nome: "Estudar SwiftUI", icone: "swift", cor: .roxo, diasFeitos: dias([0, 1, 3, 4, 5])),
        ]
        habitos.forEach(container.mainContext.insert)
        return container
    }
}
#endif
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** A porta da frente da casa. Quando alguém entra, ela acende a luz (abre o banco) e mostra a sala (a primeira tela).

| Código | O que faz |
|---|---|
| `@main` | O app começa aqui. |
| `ModelContainer(for: Habito.self)` | Monta o armário que guarda hábitos. |
| `#if DEBUG` | "Só inclua este trecho enquanto eu estiver programando." |
| `CommandLine.arguments.contains("-demo")` | "Pediram para abrir com dados de mentira?" |
| `fatalError(...)` | Fecha o app com uma mensagem. Sem o banco, ele não consegue trabalhar. |
| `WindowGroup` | A janela do app. |
| `.modelContainer(container)` | Entrega o armário a todas as telas. |
| `TabView(selection: $aba)` | As abas, lembrando qual está aberta. |
| `habitos.forEach(...)` | Faz a mesma ação com cada hábito: guardar no banco. |

**👣 O que acontece, em ordem:**

1. O iPhone abre o app.
2. O `init` monta o armário.
3. O `body` cria a janela.
4. `PrincipalView` mostra as três abas, começando por Hoje.

**🧪 Experimente:** Mude a aba inicial de `"hoje"` para `"progresso"`.

O trecho entre `#if DEBUG` e `#endif` não vai para a loja. Ele cria dados de mentira para previews e capturas.

> **Erro real deste projeto:** os previews usam esses dados. Por isso também ficam entre `#if DEBUG` e `#endif`. Sem isso, o app funciona com `⌘ R`, mas o **Archive** falha, porque ele compila em modo Release. Faça um Archive de teste cedo, não só no último dia.

## Etapa 6: a tela Hoje (módulos 06 a 08)

<!-- codigo: app/MeuRitmo/Telas/HojeView.swift -->
**Arquivo:** [`app/MeuRitmo/Telas/HojeView.swift`](app/MeuRitmo/Telas/HojeView.swift)

```swift
import SwiftData
import SwiftUI

struct HojeView: View {
    @Environment(\.modelContext) private var banco
    @Query(sort: \Habito.criadoEm) private var habitos: [Habito]
    @State private var criando = UserDefaults.standard.bool(forKey: "criando")
    @State private var editando: Habito?

    private var feitos: Int { habitos.filter { $0.feito(em: .now) }.count }

    var body: some View {
        NavigationStack {
            List {
                if !habitos.isEmpty {
                    Section {
                        ResumoDoDia(feitos: feitos, total: habitos.count)
                    }
                }
                Section {
                    ForEach(habitos) { habito in
                        LinhaHabito(habito: habito)
                            .swipeActions {
                                Button("Apagar", systemImage: "trash", role: .destructive) {
                                    banco.delete(habito)
                                }
                                Button("Editar", systemImage: "pencil") { editando = habito }
                                    .tint(.orange)
                            }
                    }
                }
            }
            .overlay {
                if habitos.isEmpty {
                    ContentUnavailableView {
                        Label("Nenhum hábito ainda", systemImage: "leaf")
                    } description: {
                        Text("Comece com algo pequeno, como beber um copo de água.")
                    } actions: {
                        Button("Criar hábito") { criando = true }
                            .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Hoje")
            .toolbar {
                Button("Novo hábito", systemImage: "plus") { criando = true }
            }
            .sheet(isPresented: $criando) { EditorHabitoView(habito: nil) }
            .sheet(item: $editando) { EditorHabitoView(habito: $0) }
        }
    }
}

struct ResumoDoDia: View {
    let feitos: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(feitos) de \(total) concluídos").font(.headline)
            ProgressView(value: Double(feitos), total: Double(total)).tint(.green)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}

struct LinhaHabito: View {
    let habito: Habito

    private var feito: Bool { habito.feito(em: .now) }
    private var sequencia: Int { Sequencia.atual(habito.diasFeitos) }

    var body: some View {
        Button {
            withAnimation(.bouncy) { habito.alternar() }
        } label: {
            HStack(spacing: 14) {
                Image(systemName: habito.icone)
                    .foregroundStyle(habito.cor.color)
                    .frame(width: 44, height: 44)
                    .background(habito.cor.color.opacity(0.15), in: .circle)

                VStack(alignment: .leading) {
                    Text(habito.nome).font(.headline).foregroundStyle(Color.primary)
                    Text(sequencia == 1 ? "1 dia seguido" : "\(sequencia) dias seguidos")
                        .font(.subheadline).foregroundStyle(Color.secondary)
                }
                Spacer()
                Image(systemName: feito ? "checkmark.circle.fill" : "circle")
                    .font(.title)
                    .foregroundStyle(feito ? habito.cor.color : .gray)
            }
        }
        .sensoryFeedback(.success, trigger: feito)
        .accessibilityElement(children: .combine)
        .accessibilityValue(feito ? "Feito hoje" : "Ainda não feito")
    }
}

#if DEBUG
#Preview {
    HojeView().modelContainer(.demonstracao)
}
#endif
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O quadro de estrelinhas da parede. Cada linha é um hábito, e um toque coloca a estrelinha do dia.

| Código | O que faz |
|---|---|
| `@Query(sort: \Habito.criadoEm)` | A janela para o armário, na ordem de criação. |
| `habitos.filter { ... }.count` | Peneira os feitos hoje e conta quantos são. |
| `if !habitos.isEmpty` | Só mostra o resumo quando há hábitos. |
| `.swipeActions { }` | Os botões que aparecem ao deslizar a linha. |
| `editando = habito` | Guarda qual hábito será editado. Isso abre a folha. |
| `.sheet(item: $editando)` | Abre a folha quando existe um item, e fecha quando volta a ser `nil`. |
| `ProgressView(value:total:)` | A barrinha que enche. |
| `withAnimation(.bouncy) { habito.alternar() }` | Marca ou desmarca, com um pulinho. |
| `.frame(...) + .background(..., in: .circle)` | O círculo colorido atrás do ícone. |
| `.sensoryFeedback(.success, trigger: feito)` | Uma vibração leve quando `feito` muda. |
| `sequencia == 1 ? ...` | Escreve "1 dia seguido" ou "2 dias seguidos". |

**👣 O que acontece, em ordem:**

1. Você toca em "Caminhar".
2. `alternar()` coloca hoje na lista.
3. O banco avisa.
4. A linha ganha o ✓ e a sequência cresce.
5. O resumo muda para "4 de 4".

**🧪 Experimente:** Quando todos estiverem feitos, mostre "Parabéns!" no resumo. Dica: `if feitos == total`.

![Tela Hoje vazia e com hábitos](imagens/hoje.png)

## Etapa 7: criar e editar (módulo 07)

<!-- codigo: app/MeuRitmo/Telas/EditorHabitoView.swift -->
**Arquivo:** [`app/MeuRitmo/Telas/EditorHabitoView.swift`](app/MeuRitmo/Telas/EditorHabitoView.swift)

```swift
import SwiftData
import SwiftUI

/// Serve para criar (habito == nil) e para editar.
struct EditorHabitoView: View {
    @Environment(\.modelContext) private var banco
    @Environment(\.dismiss) private var fechar

    let habito: Habito?
    @State private var nome: String
    @State private var icone: String
    @State private var cor: CorDoHabito

    private let icones: [(simbolo: String, nome: String)] = [
        ("star.fill", "Estrela"), ("drop.fill", "Água"), ("book.fill", "Livro"),
        ("figure.walk", "Caminhada"), ("bed.double.fill", "Sono"), ("fork.knife", "Comida"),
        ("dumbbell.fill", "Treino"), ("leaf.fill", "Folha"), ("music.note", "Música"),
        ("swift", "Swift"),
    ]

    init(habito: Habito?) {
        self.habito = habito
        _nome = State(initialValue: habito?.nome ?? "")
        _icone = State(initialValue: habito?.icone ?? "star.fill")
        _cor = State(initialValue: habito?.cor ?? .azul)
    }

    private var nomeLimpo: String { nome.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        NavigationStack {
            Form {
                Section("Nome") {
                    TextField("Ex.: Beber água", text: $nome)
                }
                Section("Ícone") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 52))]) {
                        ForEach(icones, id: \.simbolo) { opcao in
                            Button { icone = opcao.simbolo } label: {
                                Image(systemName: opcao.simbolo)
                                    .font(.title2)
                                    .frame(width: 48, height: 48)
                                    .background(icone == opcao.simbolo ? cor.color.opacity(0.25) : .clear, in: .circle)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(opcao.nome)
                            .accessibilityAddTraits(icone == opcao.simbolo ? .isSelected : [])
                        }
                    }
                }
                Section("Cor") {
                    HStack {
                        ForEach(CorDoHabito.allCases, id: \.self) { opcao in
                            Button { cor = opcao } label: {
                                Circle()
                                    .fill(opcao.color)
                                    .frame(width: 36, height: 36)
                                    .overlay {
                                        if cor == opcao { Image(systemName: "checkmark").foregroundStyle(.white).bold() }
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 44)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(opcao.rawValue.capitalized)
                            .accessibilityAddTraits(cor == opcao ? .isSelected : [])
                        }
                    }
                }
            }
            .navigationTitle(habito == nil ? "Novo hábito" : "Editar hábito")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { fechar() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar", action: salvar).disabled(nomeLimpo.isEmpty)
                }
            }
        }
    }

    private func salvar() {
        if let habito {
            habito.nome = nomeLimpo
            habito.icone = icone
            habito.cor = cor
        } else {
            banco.insert(Habito(nome: nomeLimpo, icone: icone, cor: cor))
        }
        fechar()
    }
}

#if DEBUG
#Preview {
    EditorHabitoView(habito: nil).modelContainer(.demonstracao)
}
#endif
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um rascunho a lápis. Você muda à vontade, e o caderno de verdade só é alterado quando você toca em **Salvar**.

| Código | O que faz |
|---|---|
| `let habito: Habito?` | Vazio (`nil`) quer dizer "criar um novo". Com valor, "editar este". |
| `[(simbolo: String, nome: String)]` | Uma lista de duplas: o ícone e o nome falado dele. |
| `habito?.nome ?? ""` | "Se há hábito, use o nome dele. Se não, comece em branco." |
| `.trimmingCharacters(...)` | Tira espaços sobrando, para não salvar um nome vazio. |
| `LazyVGrid` | A grade de ícones. |
| `icone == opcao.simbolo ? ... : .clear` | Pinta o fundo só do ícone escolhido. |
| `.buttonStyle(.plain)` | Faz cada ícone responder ao toque sozinho dentro da linha. |
| `.accessibilityAddTraits(.isSelected)` | Avisa ao VoiceOver qual está escolhido. |
| `if let habito { ... } else { ... }` | Editando: altera a ficha. Criando: guarda uma nova. |

**👣 O que acontece, em ordem:**

1. A folha abre com os dados copiados para o rascunho.
2. Você muda nome, ícone e cor.
3. Salvar pergunta: é novo ou já existia?.
4. Guarda e fecha.

**🧪 Experimente:** Acrescente mais um ícone à lista. Escolha um no app SF Symbols.

A mesma tela cria e edita. Os campos ficam em `@State`, e o hábito só muda ao tocar em **Salvar**. Assim, **Cancelar** funciona de verdade.

## Etapa 8: o progresso (módulo 12)

<!-- codigo: app/MeuRitmo/Telas/ProgressoView.swift -->
**Arquivo:** [`app/MeuRitmo/Telas/ProgressoView.swift`](app/MeuRitmo/Telas/ProgressoView.swift)

```swift
import Charts
import SwiftData
import SwiftUI

struct ProgressoView: View {
    @Query(sort: \Habito.criadoEm) private var habitos: [Habito]

    private var semana: [Date] { Sequencia.ultimaSemana() }

    var body: some View {
        NavigationStack {
            List {
                Section("Últimos 7 dias") {
                    Chart(semana, id: \.self) { dia in
                        BarMark(
                            x: .value("Dia", dia, unit: .day),
                            y: .value("Feitos", habitos.filter { $0.feito(em: dia) }.count)
                        )
                        .foregroundStyle(.green.gradient)
                        .cornerRadius(6)
                    }
                    .chartXAxis {
                        AxisMarks(values: .stride(by: .day)) { _ in
                            AxisValueLabel(format: .dateTime.weekday(.abbreviated), centered: true)
                        }
                    }
                    .chartYScale(domain: 0...max(habitos.count, 1))
                    .frame(height: 220)
                    .padding(.vertical)
                }
                Section("Sequência atual") {
                    ForEach(habitos) { habito in
                        LabeledContent {
                            Text("\(Sequencia.atual(habito.diasFeitos)) 🔥")
                        } label: {
                            Label(habito.nome, systemImage: habito.icone)
                        }
                    }
                }
            }
            .navigationTitle("Progresso")
        }
    }
}

#if DEBUG
#Preview {
    ProgressoView().modelContainer(.demonstracao)
}
#endif
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma torre para cada dia da semana. Quanto mais hábitos feitos, mais alta.

| Código | O que faz |
|---|---|
| `Sequencia.ultimaSemana()` | Pede a lista dos últimos 7 dias. |
| `Chart(semana, id: \.self) { dia in` | Cria uma barra para cada dia. |
| `habitos.filter { $0.feito(em: dia) }.count` | Quantos hábitos foram feitos naquele dia. |
| `.chartXAxis` | Arruma as legendas embaixo. |
| `.weekday(.abbreviated)` | Escreve "seg.", "ter.", "qua."... |
| `.chartYScale(domain: 0...max(habitos.count, 1))` | A altura vai de 0 ao total de hábitos. O `max` evita uma escala vazia. |
| `LabeledContent` | Uma linha com nome de um lado e valor do outro. |

**👣 O que acontece, em ordem:**

1. Pega os 7 dias.
2. Para cada dia, conta os hábitos feitos.
3. Desenha a barra.
4. Embaixo, mostra a sequência de cada hábito.

**🧪 Experimente:** Pinte de laranja só a barra de hoje. Dica: `Calendar.current.isDateInToday(dia)`.

## Etapa 9: lembrete e ajustes (módulos 10 e 11)

<!-- codigo: app/MeuRitmo/Servicos/Lembrete.swift -->
**Arquivo:** [`app/MeuRitmo/Servicos/Lembrete.swift`](app/MeuRitmo/Servicos/Lembrete.swift)

```swift
import UserNotifications

/// Agenda um único lembrete diário, direto no aparelho.
enum Lembrete {
    private static let identificador = "lembrete-diario"

    /// Devolve false se a pessoa não deu permissão.
    static func ativar(hora: Int, minuto: Int) async throws -> Bool {
        let central = UNUserNotificationCenter.current()
        guard try await central.requestAuthorization(options: [.alert, .sound]) else {
            return false
        }

        let conteudo = UNMutableNotificationContent()
        conteudo.title = "Como vai o seu ritmo?"
        conteudo.body = "Marque os hábitos que você fez hoje."
        conteudo.sound = .default

        let gatilho = UNCalendarNotificationTrigger(
            dateMatching: DateComponents(hour: hora, minute: minuto),
            repeats: true
        )
        // O mesmo identificador substitui o lembrete anterior.
        try await central.add(UNNotificationRequest(identifier: identificador, content: conteudo, trigger: gatilho))
        return true
    }

    static func desativar() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [identificador])
    }
}
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um despertador. Você escolhe a hora, e ele toca todos os dias, até com o app fechado.

| Código | O que faz |
|---|---|
| `UNUserNotificationCenter.current()` | A central de avisos do iPhone. |
| `requestAuthorization(options:)` | Pergunta: "posso mandar avisos?" A resposta é sim ou não. |
| `guard ... else { return false }` | Se a pessoa disse não, para aqui e avisa quem chamou. |
| `UNMutableNotificationContent` | O bilhete do aviso: título, texto e som. |
| `DateComponents(hour:minute:)` | O horário escolhido. |
| `repeats: true` | Repete todo dia. |
| `identifier: identificador` | O nome do despertador. Usar o mesmo nome troca o antigo, em vez de criar dois. |
| `removePendingNotificationRequests` | Desliga o despertador. |

**👣 O que acontece, em ordem:**

1. Pede permissão.
2. Escreve o bilhete.
3. Marca a hora.
4. Entrega ao iPhone.
5. O iPhone cuida do resto.

**🧪 Experimente:** Mude a frase do lembrete para algo com a sua cara.

<!-- codigo: app/MeuRitmo/Telas/AjustesView.swift -->
**Arquivo:** [`app/MeuRitmo/Telas/AjustesView.swift`](app/MeuRitmo/Telas/AjustesView.swift)

```swift
import SwiftUI

struct AjustesView: View {
    @AppStorage("lembreteAtivo") private var lembreteAtivo = false
    @AppStorage("lembreteMinutos") private var minutos = 20 * 60 // 20h00
    @State private var aviso: String?

    // TROQUE pelo endereço do seu site antes de publicar.
    private let site = URL(string: "https://exemplo.com/meu-ritmo")!

    private var horario: Binding<Date> {
        Binding {
            Calendar.current.date(bySettingHour: minutos / 60, minute: minutos % 60, second: 0, of: .now) ?? .now
        } set: { nova in
            let partes = Calendar.current.dateComponents([.hour, .minute], from: nova)
            minutos = (partes.hour ?? 20) * 60 + (partes.minute ?? 0)
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Lembrete") {
                    Toggle("Lembrar todo dia", isOn: $lembreteAtivo)
                    if lembreteAtivo {
                        DatePicker("Horário", selection: horario, displayedComponents: .hourAndMinute)
                    }
                    if let aviso {
                        Text(aviso).font(.footnote).foregroundStyle(.red)
                    }
                }
                Section("Sobre") {
                    Link("Política de privacidade", destination: site.appending(path: "privacidade.html"))
                    Link("Ajuda", destination: site.appending(path: "suporte.html"))
                    LabeledContent("Versão", value: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "–")
                }
                Section {
                    Text("Seus hábitos ficam apenas neste aparelho.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Ajustes")
            .onChange(of: lembreteAtivo) { atualizarLembrete() }
            .onChange(of: minutos) { atualizarLembrete() }
        }
    }

    private func atualizarLembrete() {
        guard lembreteAtivo else {
            Lembrete.desativar()
            return
        }
        aviso = nil
        Task {
            do {
                if try await !Lembrete.ativar(hora: minutos / 60, minuto: minutos % 60) {
                    lembreteAtivo = false
                    aviso = "Permita as notificações nos Ajustes do iPhone."
                }
            } catch {
                lembreteAtivo = false
                aviso = "Não foi possível criar o lembrete."
            }
        }
    }
}

#Preview {
    AjustesView()
}
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O painel de controle do app, com a chave do lembrete e as informações.

| Código | O que faz |
|---|---|
| `@AppStorage("lembreteMinutos")` | Guarda a hora como minutos desde a meia-noite: 20h é 20 × 60 = 1200. |
| `Binding<Date> { } set: { }` | Um tradutor de mão dupla: mostra os minutos como hora e grava a hora como minutos. |
| `minutos / 60` | A hora: 1200 ÷ 60 = 20. |
| `minutos % 60` | O que sobra: os minutos. |
| `if lembreteAtivo` | O horário só aparece com o lembrete ligado. |
| `Link(..., destination:)` | Abre uma página no navegador. |
| `.onChange(of: lembreteAtivo)` | "Quando este valor mudar, faça isto." |
| `Task { }` | Permite usar `await` aqui dentro. |
| `lembreteAtivo = false` | Sem permissão, a chave volta para desligado. A tela não mente. |

**👣 O que acontece, em ordem:**

1. Você liga a chave.
2. `onChange` chama `atualizarLembrete`.
3. O app pede permissão.
4. Se sim, o despertador é marcado; se não, a chave desliga e aparece uma explicação.

**🧪 Experimente:** Escreva uma frase sua no rodapé.

A permissão só é pedida quando a pessoa liga o lembrete. Nesse momento, o motivo está claro.

![Tela de progresso e tela de ajustes](imagens/progresso-ajustes.png)

## Etapa 10: ícone e privacidade

- **Ícone:** arraste um PNG de 1024 × 1024 para `Assets → AppIcon`.
- **Privacidade:** o app usa `@AppStorage`, que usa `UserDefaults`. A Apple pede um motivo declarado, neste arquivo:

<!-- codigo: app/MeuRitmo/PrivacyInfo.xcprivacy -->
**Arquivo:** [`app/MeuRitmo/PrivacyInfo.xcprivacy`](app/MeuRitmo/PrivacyInfo.xcprivacy)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>NSPrivacyTracking</key>
	<false/>
	<key>NSPrivacyTrackingDomains</key>
	<array/>
	<key>NSPrivacyCollectedDataTypes</key>
	<array/>
	<key>NSPrivacyAccessedAPITypes</key>
	<array>
		<dict>
			<key>NSPrivacyAccessedAPIType</key>
			<string>NSPrivacyAccessedAPICategoryUserDefaults</string>
			<key>NSPrivacyAccessedAPITypeReasons</key>
			<array>
				<string>CA92.1</string>
			</array>
		</dict>
	</array>
</dict>
</plist>
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** A etiqueta de ingredientes de um alimento: conta o que há dentro, com sinceridade.

| Código | O que faz |
|---|---|
| `NSPrivacyTracking: false` | "Este app não segue a pessoa por outros apps e sites." |
| `NSPrivacyTrackingDomains` | Endereços usados para rastrear: nenhum. |
| `NSPrivacyCollectedDataTypes` | Dados coletados: nenhum. |
| `NSPrivacyAccessedAPITypes` | Recursos do iPhone que exigem um motivo. |

**👣 O que acontece, em ordem:**

1. O Xcode junta este arquivo ao app.
2. A Apple lê durante o envio.
3. Se faltar um motivo, ela avisa por e-mail.

**🧪 Experimente:** No Xcode, clique no arquivo e veja a mesma informação em forma de tabela.

O motivo `CA92.1` significa "ler e gravar informações usadas só pelo próprio app".

## Etapa 11: publicar o site (módulo 15)

1. Edite os campos entre colchetes em `site/privacidade.html` e `site/suporte.html`.
2. Publique no GitHub Pages.
3. Troque o endereço `https://exemplo.com/meu-ritmo` em `AjustesView.swift`.

## Etapa 12: publicar o app (módulo 17)

1. Troque o Bundle Identifier `com.exemplo.meuritmo` pelo seu e selecione seu Team.
2. Escolha **outro nome** para a loja, pois ele precisa ser único.
3. Siga [a lista de conferência](loja/checklist.md) e use [os textos prontos](loja/textos.md).
4. **Product → Archive → Distribute App**.
5. Teste com pessoas no TestFlight.
6. Envie para revisão.

![Do código até a loja](imagens/jornada.svg)

> **Deixe com a sua cara.** Enviar este app sem mudanças pode levar a uma recusa por falta de originalidade. Mude o nome, o visual e acrescente uma ideia sua.

## Plano de quatro semanas

| Semana | Entrega |
|---|---|
| 1 | Etapas 1 a 5: modelo, regras e testes |
| 2 | Etapas 6 a 9: todas as telas |
| 3 | Etapas 10 e 11, sua ideia própria e TestFlight |
| 4 | Ajustes, capturas e envio |

## Próximos passos

1. Widget na tela de início (WidgetKit).
2. Sincronização entre aparelhos (CloudKit).
3. Tradução para inglês (módulo 13).
4. Dicas vindas da sua API (módulo 16).
