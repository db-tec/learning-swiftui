# Módulo 10: Guardando dados

**Nível:** intermediário · **Tempo sugerido:** 6 a 8 horas · **Pré-requisito:** módulo 09

Um `@State` some quando o app fecha. Veja onde guardar o que precisa ficar.

| O que guardar | Onde |
|---|---|
| Preferências pequenas (tema, nome) | `@AppStorage` |
| Dados do app (tarefas, hábitos) | **SwiftData** |
| Senhas e tokens | **Keychain** |
| Arquivos grandes | Pasta de documentos do app |

> **Segurança:** nunca guarde senha em `@AppStorage`. Ele não foi feito para segredos.

## 1. Preferências com @AppStorage

<!-- codigo: exemplos/PreferenciasView.swift -->
**Arquivo:** [`exemplos/PreferenciasView.swift`](exemplos/PreferenciasView.swift)

```swift
import SwiftUI

struct PreferenciasView: View {
    // O texto entre parênteses é a chave usada para guardar o valor.
    @AppStorage("lab.nome") private var nome = "Visitante"
    @AppStorage("lab.tamanhoTexto") private var tamanho = 20.0
    @AppStorage("lab.modoLeitura") private var modoLeitura = true

    var body: some View {
        Form {
            Section("Preferências") {
                TextField("Nome", text: $nome)
                Toggle("Modo leitura", isOn: $modoLeitura)
                Slider(value: $tamanho, in: 14...34) { Text("Tamanho do texto") }
            }
            Section("Resultado") {
                Text("Boa leitura, \(nome)!")
                    .font(.system(size: tamanho, design: modoLeitura ? .serif : .default))
            }
        }
    }
}

#Preview {
    PreferenciasView()
}
```
<!-- fim -->
<!-- telas: PreferenciasView -->
<p align="center" class="telas">
  <img src="imagens/PreferenciasView.png" alt="Tela do exemplo PreferenciasView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um caderninho que o app guarda no bolso. Ao fechar e abrir, o que foi anotado continua lá.

| Código | O que faz |
|---|---|
| `@AppStorage("lab.nome")` | Como o `@State`, mas anota no caderninho. `"lab.nome"` é o título da página. |
| `= "Visitante"` | O valor usado enquanto não houver nada anotado. |
| `Slider(value: $tamanho, in: 14...34)` | Uma barra que vai de 14 a 34. |
| `modoLeitura ? .serif : .default` | Se o modo leitura está ligado, usa letra de livro. |

**👣 O que acontece, em ordem:**

1. Você muda o nome.
2. O valor é anotado na hora.
3. Você fecha o app.
4. Ao abrir, o `@AppStorage` lê a anotação e mostra seu nome.

**🧪 Experimente:** Mude o nome, pare o app com `⌘ .` e abra de novo. O nome continua lá?

## 2. Banco de dados com SwiftData

![Model, ModelContainer, Query e tela](imagens/swiftdata.svg)

<!-- codigo: exemplos/TarefasSalvasView.swift -->
**Arquivo:** [`exemplos/TarefasSalvasView.swift`](exemplos/TarefasSalvasView.swift)

```swift
import SwiftData
import SwiftUI

// @Model transforma a classe em uma "tabela" do banco.
@Model
final class TarefaSalva {
    var titulo: String
    var concluida: Bool
    var criadaEm: Date

    init(titulo: String, concluida: Bool = false, criadaEm: Date = .now) {
        self.titulo = titulo
        self.concluida = concluida
        self.criadaEm = criadaEm
    }
}

struct TarefasSalvasView: View {
    @Environment(\.modelContext) private var banco
    // @Query lê o banco e atualiza a tela quando algo muda.
    @Query(sort: \TarefaSalva.criadaEm, order: .reverse) private var tarefas: [TarefaSalva]
    @State private var titulo = ""

    var body: some View {
        NavigationStack {
            List {
                HStack {
                    TextField("Nova tarefa", text: $titulo)
                    Button("Salvar", action: salvar).disabled(titulo.isEmpty)
                }
                ForEach(tarefas) { tarefa in
                    Button {
                        tarefa.concluida.toggle()
                    } label: {
                        Label(tarefa.titulo, systemImage: tarefa.concluida ? "checkmark.circle.fill" : "circle")
                    }
                }
                .onDelete { posicoes in
                    for posicao in posicoes { banco.delete(tarefas[posicao]) }
                }
            }
            .navigationTitle("Tarefas salvas")
        }
    }

    private func salvar() {
        banco.insert(TarefaSalva(titulo: titulo))
        titulo = ""
    }
}

extension ModelContainer {
    /// Banco temporário, só na memória: ideal para previews e testes.
    static var tarefasDeExemplo: ModelContainer {
        let configuracao = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: TarefaSalva.self, configurations: configuracao)
        container.mainContext.insert(TarefaSalva(titulo: "Ler o módulo 10", concluida: true))
        container.mainContext.insert(TarefaSalva(titulo: "Criar meu primeiro @Model"))
        return container
    }
}

#Preview {
    TarefasSalvasView().modelContainer(.tarefasDeExemplo)
}
```
<!-- fim -->
<!-- telas: TarefasSalvasView -->
<p align="center" class="telas">
  <img src="imagens/TarefasSalvasView.png" alt="Tela do exemplo TarefasSalvasView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um armário com gavetas. O `@Model` diz o que cabe em cada ficha. O `modelContext` é a pessoa que guarda e retira. O `@Query` é uma janela que sempre mostra as fichas em dia.

| Código | O que faz |
|---|---|
| `@Model` | Transforma a classe em uma ficha que pode ser guardada. |
| `init(...)` | Preenche uma ficha nova. |
| `criadaEm: Date = .now` | Se ninguém disser a data, usa o momento atual. |
| `@Environment(\.modelContext)` | Chama a pessoa que cuida do armário. Demos a ela o nome `banco`. |
| `@Query(sort: ..., order: .reverse)` | Mostra as fichas, da mais nova para a mais antiga. |
| `\TarefaSalva.criadaEm` | O caminho até um campo: "o `criadaEm` de cada tarefa". |
| `banco.insert(...)` | Guarda uma ficha nova. |
| `banco.delete(...)` | Joga uma ficha fora. |
| `tarefa.concluida.toggle()` | Muda a ficha. O armário percebe sozinho. |
| `isStoredInMemoryOnly: true` | Um armário de mentirinha, que some ao fechar. Bom para testes. |
| `try!` | "Tenho certeza de que não falha." Aceitável só em exemplos e previews. |

**👣 O que acontece, em ordem:**

1. Você escreve e toca em Salvar.
2. `banco.insert` guarda a ficha.
3. O `@Query` percebe.
4. A lista mostra a tarefa nova no topo.
5. O campo é limpo.

**🧪 Experimente:** Mude `.reverse` para `.forward`. O que acontece com a ordem?

No app de verdade, crie o banco uma vez, no arquivo principal:

```swift
@main
struct MeuApp: App {
    var body: some Scene {
        WindowGroup { TarefasSalvasView() }
            .modelContainer(for: TarefaSalva.self)
    }
}
```

| Ação | Código |
|---|---|
| Criar | `banco.insert(tarefa)` |
| Ler | `@Query private var tarefas: [TarefaSalva]` |
| Alterar | `tarefa.titulo = "Novo"` |
| Apagar | `banco.delete(tarefa)` |

O SwiftData salva sozinho em intervalos. Para garantir a gravação na hora, use `try banco.save()`.

> **Depois de publicar:** mudar o `@Model` altera o banco de quem já usa o app. Uma propriedade nova precisa de valor padrão. Mudanças maiores pedem um plano de migração (`SchemaMigrationPlan`).

## Exercício

Crie um diário: texto, humor e data, guardados com SwiftData, do mais novo para o mais antigo. Feche o app, abra de novo e confira se continua lá.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Crie a ficha com `@Model`: texto, humor e data.
2. Leia com `@Query`, usando `order: .reverse`.
3. O botão Guardar chama `banco.insert` e limpa o campo.
4. Entregue o banco com `.modelContainer(for: PaginaDoDiario.self)`.

<!-- solucao: DiarioView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/DiarioView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/DiarioView.swift`](solucoes/DiarioView.swift)
<!-- fim -->

## Teste sua memória

1. Onde guardar uma senha?
2. O que `@Query` faz?

### Respostas
1. No Keychain.
2. Lê os dados do banco e atualiza a tela quando eles mudam.

**Parabéns, você terminou o nível intermediário!** Você já consegue criar um app completo que funciona sem internet.
