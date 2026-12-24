# Dicionário de funções

Procure pelo que você **quer fazer**. A última coluna diz em qual módulo aprender mais.

## Linguagem Swift

| Quero... | Uso | Exemplo | Módulo |
|---|---|---|---|
| guardar algo que não muda | `let` | `let nome = "Ana"` | 02 |
| guardar algo que muda | `var` | `var pontos = 0` | 02 |
| mostrar uma mensagem para mim | `print` | `print("Oi")` | 02 |
| colocar um valor no texto | `\( )` | `"Oi, \(nome)"` | 02 |
| escolher um caminho | `if` / `else` | `if pontos > 10 { }` | 02 |
| escolher entre muitos casos | `switch` | `switch dia { }` | 02 |
| exigir algo para continuar | `guard` | `guard idade > 0 else { return }` | 02 |
| repetir para cada item | `for` | `for fruta in frutas { }` | 02 |
| repetir enquanto for verdade | `while` | `while vidas > 0 { }` | 14 |
| criar uma ação com nome | `func` | `func pular() { }` | 02 |
| devolver um resultado | `return` | `return total` | 02 |
| dizer que pode não haver valor | `?` | `var apelido: String?` | 02 |
| dar um valor reserva | `??` | `apelido ?? "sem apelido"` | 02 |
| escolher em uma linha só | `? :` | `ligado ? "Sim" : "Não"` | 06 |
| criar um molde de dados | `struct` | `struct Livro { }` | 03 |
| criar opções fechadas | `enum` | `enum Cor { case azul }` | 03 |
| criar um objeto compartilhado | `class` | `final class Loja { }` | 03 |
| criar uma lista de exigências | `protocol` | `protocol Forma { }` | 03 |
| tentar algo que pode falhar | `do` `try` `catch` | `do { try salvar() } catch { }` | 03 |
| esperar sem travar | `await` | `await carregar()` | 11 |

## Contas e comparações

| Sinal | Significa | Exemplo | Resultado |
|---|---|---|---|
| `+` `-` `*` `/` | Mais, menos, vezes, dividir | `6 / 2` | `3` |
| `%` | Resto da divisão | `7 % 3` | `1` |
| `=` | Guarde | `x = 5` | – |
| `==` | É igual? | `5 == 5` | `true` |
| `!=` | É diferente? | `5 != 5` | `false` |
| `>` `<` | Maior, menor | `3 > 8` | `false` |
| `>=` `<=` | Maior ou igual, menor ou igual | `8 >= 8` | `true` |
| `&&` | E (os dois) | `true && false` | `false` |
| <code>&#124;&#124;</code> | Ou (pelo menos um) | <code>true &#124;&#124; false</code> | `true` |
| `!` antes | Não (o contrário) | `!true` | `false` |
| `+=` `-=` | Some e guarde, tire e guarde | `x += 1` | – |

## Listas

| Quero... | Uso |
|---|---|
| acrescentar no fim | `lista.append("uva")` |
| contar | `lista.count` |
| saber se está vazia | `lista.isEmpty` |
| pegar o primeiro | `lista.first` |
| saber se contém | `lista.contains("uva")` |
| ficar só com alguns | `lista.filter { $0.count > 3 }` |
| transformar todos | `lista.map { $0.uppercased() }` |
| ordenar | `lista.sorted()` |
| somar números | `numeros.reduce(0, +)` |
| apagar tudo | `lista.removeAll()` |

## Peças da tela

| Quero... | Uso | Módulo |
|---|---|---|
| escrever um texto | `Text("Oi")` | 04 |
| mostrar um ícone | `Image(systemName: "star")` | 04 |
| juntar ícone e texto | `Label("Casa", systemImage: "house")` | 04 |
| ter um botão | `Button("Ok") { }` | 04 |
| empilhar para baixo | `VStack { }` | 05 |
| colocar lado a lado | `HStack { }` | 05 |
| colocar um sobre o outro | `ZStack { }` | 05 |
| empurrar para as pontas | `Spacer()` | 05 |
| rolar a tela | `ScrollView { }` | 05 |
| digitar um texto | `TextField("Nome", text: $nome)` | 06 |
| ligar e desligar | `Toggle("Som", isOn: $som)` | 06 |
| arrastar uma barra | `Slider(value: $volume)` | 06 |
| aumentar e diminuir | `Stepper("Total", value: $total)` | 06 |
| escolher uma opção | `Picker("Cor", selection: $cor) { }` | 06 |
| fazer uma lista | `List { }` | 07 |
| fazer um formulário | `Form { }` | 07 |
| abrir outra tela | `NavigationLink` | 08 |
| ter abas | `TabView { }` | 08 |
| mostrar carregamento | `ProgressView()` | 11 |
| desenhar um gráfico | `Chart { }` | 12 |

## Ajustes (modificadores)

| Quero... | Uso | Módulo |
|---|---|---|
| mudar o tamanho da letra | `.font(.title)` | 04 |
| deixar em negrito | `.bold()` | 04 |
| mudar a cor | `.foregroundStyle(.red)` | 04 |
| pintar o fundo | `.background(.yellow)` | 04 |
| dar espaço em volta | `.padding()` | 04 |
| definir o tamanho | `.frame(width: 100, height: 50)` | 05 |
| ocupar toda a largura | `.frame(maxWidth: .infinity)` | 05 |
| arredondar os cantos | `.clipShape(.rect(cornerRadius: 12))` | 04 |
| deixar transparente | `.opacity(0.5)` | 05 |
| pôr sombra | `.shadow(radius: 8)` | 05 |
| mover de lugar | `.offset(x: 10, y: 0)` | 05 |
| girar | `.rotationEffect(.degrees(45))` | 12 |
| desligar um botão | `.disabled(true)` | 04 |
| pôr título na tela | `.navigationTitle("Início")` | 08 |
| abrir uma folha | `.sheet(isPresented: $aberta) { }` | 08 |
| mostrar um aviso | `.alert("Oi", isPresented: $aviso) { }` | 07 |
| dar nome para o VoiceOver | `.accessibilityLabel("Fechar")` | 13 |

## Guardar e compartilhar valores

| Quero... | Uso | Módulo |
|---|---|---|
| um valor que muda a tela | `@State` | 06 |
| alterar o valor do pai | `@Binding` | 06 |
| compartilhar entre telas | `@Observable` | 09 |
| editar um objeto recebido | `@Bindable` | 09 |
| pegar algo do ambiente | `@Environment` | 08 |
| lembrar uma preferência | `@AppStorage` | 10 |
| criar uma ficha no banco | `@Model` | 10 |
| ler fichas do banco | `@Query` | 10 |
