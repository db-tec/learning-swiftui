# Módulo 07: Listas e formulários

**Nível:** intermediário · **Tempo sugerido:** 6 a 8 horas · **Pré-requisito:** módulo 06

Mensagens, contatos, ajustes: boa parte dos apps é lista ou formulário.

## 1. Mostrar uma lista

Cada item precisa de uma identidade. `Identifiable` pede um `id` único, para o SwiftUI saber quem entrou, saiu ou mudou de lugar.

<!-- codigo: exemplos/ListaFilmesView.swift -->
**Arquivo:** [`exemplos/ListaFilmesView.swift`](exemplos/ListaFilmesView.swift)

```swift
import SwiftUI

// Identifiable: cada item tem um "id" único, como um CPF.
struct Filme: Identifiable, Hashable {
    let id = UUID()
    let titulo: String
    let ano: Int
    let genero: String

    static let exemplos = [
        Filme(titulo: "Central do Brasil", ano: 1998, genero: "Drama"),
        Filme(titulo: "Cidade de Deus", ano: 2002, genero: "Crime"),
        Filme(titulo: "O Auto da Compadecida", ano: 2000, genero: "Comédia"),
        Filme(titulo: "Bacurau", ano: 2019, genero: "Suspense"),
        Filme(titulo: "Que Horas Ela Volta?", ano: 2015, genero: "Drama"),
    ]
}

struct ListaFilmesView: View {
    var body: some View {
        List(Filme.exemplos) { filme in
            HStack {
                Image(systemName: "film").foregroundStyle(.indigo)
                VStack(alignment: .leading) {
                    Text(filme.titulo).font(.headline)
                    Text(filme.genero).foregroundStyle(.secondary)
                }
                Spacer()
                Text(String(filme.ano)).monospacedDigit()
            }
        }
    }
}

#Preview {
    ListaFilmesView()
}
```
<!-- fim -->
<!-- telas: ListaFilmesView -->
<p align="center" class="telas">
  <img src="imagens/ListaFilmesView.png" alt="Tela do exemplo ListaFilmesView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma lista de chamada. Cada aluno tem um número só dele, porque pode haver duas "Anas" na turma. O `id` é esse número.

| Código | O que faz |
|---|---|
| `Identifiable` | Promete que cada filme tem um `id` único. |
| `Hashable` | Deixa o Swift comparar e localizar filmes rapidamente. |
| `let id = UUID()` | Sorteia um código enorme que não se repete. |
| `static let exemplos` | Uma lista que pertence à forma `Filme`, não a um filme. Usamos com `Filme.exemplos`. |
| `List(Filme.exemplos) { filme in` | "Para cada filme, desenhe uma linha assim." |
| `String(filme.ano)` | Mostra 1998, e não 1.998. |
| `.monospacedDigit()` | Todos os números ficam com a mesma largura, alinhados. |

**👣 O que acontece, em ordem:**

1. A `List` pega o primeiro filme.
2. Desenha ícone, título, gênero e ano.
3. Repete até o último.
4. Se não couber na tela, você pode rolar.

**🧪 Experimente:** Acrescente seu filme favorito à lista.

> **Cuidado:** não use a posição na lista como `id` se os itens podem ser movidos ou apagados.

## 2. Adicionar, marcar, mover e apagar

<!-- codigo: exemplos/ListaEditavelView.swift -->
**Arquivo:** [`exemplos/ListaEditavelView.swift`](exemplos/ListaEditavelView.swift)

```swift
import SwiftUI

struct Afazer: Identifiable {
    let id = UUID()
    var titulo: String
    var feito = false
}

struct ListaEditavelView: View {
    @State private var novo = ""
    @State private var afazeres = [
        Afazer(titulo: "Estudar listas", feito: true),
        Afazer(titulo: "Fazer o exercício"),
        Afazer(titulo: "Tomar água"),
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        TextField("Nova tarefa", text: $novo)
                            .onSubmit(adicionar)
                        Button("Adicionar", action: adicionar)
                            .disabled(textoLimpo.isEmpty)
                    }
                }

                Section("Tarefas") {
                    // $afazeres permite alterar cada item dentro da linha.
                    ForEach($afazeres) { $afazer in
                        Toggle(afazer.titulo, isOn: $afazer.feito)
                            .strikethrough(afazer.feito)
                    }
                    .onDelete { afazeres.remove(atOffsets: $0) }
                    .onMove { afazeres.move(fromOffsets: $0, toOffset: $1) }
                }
            }
            .navigationTitle("Hoje")
            .toolbar { EditButton() }
        }
    }

    private var textoLimpo: String {
        novo.trimmingCharacters(in: .whitespaces)
    }

    private func adicionar() {
        guard !textoLimpo.isEmpty else { return }
        afazeres.append(Afazer(titulo: textoLimpo))
        novo = ""
    }
}

#Preview {
    ListaEditavelView()
}
```
<!-- fim -->
<!-- telas: ListaEditavelView -->
<p align="center" class="telas">
  <img src="imagens/ListaEditavelView.png" alt="Tela do exemplo ListaEditavelView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma lista de tarefas na porta da geladeira: você escreve, risca, troca de lugar e apaga.

| Código | O que faz |
|---|---|
| `ForEach($afazeres) { $afazer in` | O `$` deixa cada linha **alterar** a sua tarefa. |
| `Toggle(afazer.titulo, isOn: $afazer.feito)` | A chave marca se está feita. |
| `.strikethrough(afazer.feito)` | Risca o texto quando está feita. |
| `.onDelete { ... }` | Liga o gesto de deslizar para apagar. O `$0` traz a posição apagada. |
| `.onMove { ... }` | Permite arrastar no modo Editar. `$0` é de onde saiu e `$1` é para onde vai. |
| `.onSubmit(adicionar)` | Chama a função quando a pessoa aperta "retorno" no teclado. |
| `trimmingCharacters(in: .whitespaces)` | Tira os espaços do começo e do fim. |
| `guard !textoLimpo.isEmpty` | O `!` significa "não": "só continue se **não** estiver vazio". |
| `novo = ""` | Limpa o campo para a próxima tarefa. |

**👣 O que acontece, em ordem:**

1. Você digita "Ler" e toca em Adicionar.
2. A função tira os espaços e confere se sobrou algo.
3. Coloca a tarefa no fim da lista.
4. Limpa o campo.
5. A tela mostra a linha nova.

**🧪 Experimente:** Troque `append(...)` por `insert(..., at: 0)`. Onde a tarefa nova aparece?

Deslize uma linha para a esquerda para apagar. Toque em **Editar** para mover.

## 3. Busca e tela vazia

Uma lista vazia sem explicação parece defeito. `ContentUnavailableView` resolve isso.

<!-- codigo: exemplos/BuscaFilmesView.swift -->
**Arquivo:** [`exemplos/BuscaFilmesView.swift`](exemplos/BuscaFilmesView.swift)

```swift
import SwiftUI

struct BuscaFilmesView: View {
    @State private var busca: String

    init(busca: String = "") {
        _busca = State(initialValue: busca)
    }

    private var resultado: [Filme] {
        guard !busca.isEmpty else { return Filme.exemplos }
        // Ignora acentos e diferença entre maiúsculas e minúsculas.
        return Filme.exemplos.filter { $0.titulo.localizedStandardContains(busca) }
    }

    var body: some View {
        NavigationStack {
            List(resultado) { filme in
                Text(filme.titulo)
            }
            .navigationTitle("Filmes")
            .searchable(text: $busca, prompt: "Buscar filme")
            .overlay {
                if resultado.isEmpty {
                    ContentUnavailableView.search(text: busca)
                }
            }
        }
    }
}

#Preview {
    BuscaFilmesView()
}
```
<!-- fim -->
<!-- telas: BuscaFilmesView, BuscaFilmesView-vazio -->
<p align="center" class="telas">
  <img src="imagens/BuscaFilmesView.png" alt="Tela do exemplo BuscaFilmesView no iPhone" width="230">
  <img src="imagens/BuscaFilmesView-vazio.png" alt="Tela do exemplo BuscaFilmesView-vazio no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você procura um livro na estante. Sem dizer o nome, vê todos. Dizendo "Cidade", vê só os que têm essa palavra.

| Código | O que faz |
|---|---|
| `private var resultado` | A lista já filtrada, calculada na hora. |
| `guard !busca.isEmpty else` | "Se nada foi digitado, devolva todos." |
| `.filter { ... }` | A peneira: ficam só os que passam no teste. |
| `localizedStandardContains(busca)` | Pergunta "contém este pedaço?", sem ligar para acentos ou letras maiúsculas. |
| `.searchable(text: $busca)` | Coloca o campo de busca na tela. |
| `.overlay { }` | Desenha algo por cima da lista. |
| `ContentUnavailableView.search` | Uma mensagem pronta de "nada encontrado". |

**👣 O que acontece, em ordem:**

1. Você digita "cid".
2. `busca` muda.
3. `resultado` é calculado de novo.
4. Só "Cidade de Deus" passa na peneira.
5. A lista mostra um filme.

**🧪 Experimente:** Mude o filtro para procurar também no `genero`. Dica: use `||`, que significa "ou".

## 4. Formulário com validação

<!-- codigo: exemplos/CadastroView.swift -->
**Arquivo:** [`exemplos/CadastroView.swift`](exemplos/CadastroView.swift)

```swift
import SwiftUI

struct CadastroView: View {
    @State private var nome = ""
    @State private var email = "ana@"
    @State private var nascimento = Date(timeIntervalSince1970: 946_728_000)
    @State private var aceitouTermos = false
    @State private var enviado = false

    private var emailValido: Bool {
        email.contains(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)
    }

    private var podeEnviar: Bool {
        !nome.isEmpty && emailValido && aceitouTermos
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Dados pessoais") {
                    TextField("Nome", text: $nome)
                        .textContentType(.name)
                    TextField("E-mail", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                    if !email.isEmpty && !emailValido {
                        Text("Digite um e-mail completo")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    DatePicker("Nascimento", selection: $nascimento, in: ...Date.now, displayedComponents: .date)
                }

                Section {
                    Toggle("Aceito os termos", isOn: $aceitouTermos)
                    Button("Criar conta") { enviado = true }
                        .disabled(!podeEnviar)
                }
            }
            .navigationTitle("Cadastro")
            .alert("Conta criada!", isPresented: $enviado) {
                Button("OK") { }
            }
        }
    }
}

#Preview {
    CadastroView()
}
```
<!-- fim -->
<!-- telas: CadastroView -->
<p align="center" class="telas">
  <img src="imagens/CadastroView.png" alt="Tela do exemplo CadastroView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O porteiro do parque confere três coisas: nome, e-mail e termos. O portão só abre quando as três estão certas.

| Código | O que faz |
|---|---|
| `email.contains(/.../)` | Compara o e-mail com um **desenho**: algo, `@`, algo, ponto, algo. Esse desenho se chama expressão regular. |
| `[^\s@]+` | "Uma ou mais letras que não sejam espaço nem @." |
| `!nome.isEmpty && emailValido && aceitouTermos` | As três respostas precisam ser "sim". |
| `.textContentType(.name)` | Ajuda o iPhone a sugerir o preenchimento. |
| `.textInputAutocapitalization(.never)` | Não coloca letra maiúscula sozinho. |
| `in: ...Date.now` | Só aceita datas até hoje. |
| `.disabled(!podeEnviar)` | Desliga o botão enquanto **não** puder enviar. |
| `.alert(isPresented: $enviado)` | Mostra o aviso quando `enviado` vira `true`. |

**👣 O que acontece, em ordem:**

1. "ana@" não combina com o desenho.
2. Aparece a mensagem vermelha.
3. Você completa o e-mail, escreve o nome e aceita os termos.
4. `podeEnviar` vira `true`.
5. O botão acende.

**🧪 Experimente:** Exija que o nome tenha pelo menos 3 letras. Dica: `nome.count >= 3`.

Três cuidados que melhoram um formulário:

- O teclado certo (`keyboardType`) para cada campo.
- O erro escrito perto do campo, em linguagem simples.
- O botão desativado até tudo estar certo.

## Exercício

Faça uma lista de compras com quantidade, marcação de "comprado", contagem do que falta e opção de apagar.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Crie a ficha do item: nome, quantidade e comprado.
2. Guarde a lista em `@State`.
3. Use `ForEach($itens) { $item in` para alterar dentro da linha.
4. O que falta é uma conta: peneire os não comprados e use `.count`.

<!-- solucao: ComprasView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/ComprasView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/ComprasView.swift`](solucoes/ComprasView.swift)
<!-- fim -->

## Teste sua memória

1. Para que serve `Identifiable`?
2. Por que usar `ForEach($itens) { $item in ... }`?

### Respostas
1. Dar uma identidade única a cada item da lista.
2. Para poder alterar o item dentro da própria linha.
