# Módulo 03: Criando seus próprios tipos

**Nível:** iniciante · **Tempo sugerido:** 5 a 7 horas · **Pré-requisito:** módulo 02

Até aqui você usou tipos prontos. Agora vai criar os seus: um livro, um pedido, um carrinho.

## 1. struct: um molde para dados

<!-- codigo: exemplos/01-struct.swift -->
**Arquivo:** [`exemplos/01-struct.swift`](exemplos/01-struct.swift)

```swift
struct Livro {
    let titulo: String
    let paginas: Int
    var lidas = 0

    // Propriedade calculada: não é guardada, é feita na hora.
    var progresso: Double {
        Double(lidas) / Double(paginas)
    }

    // mutating: este método altera a própria struct.
    mutating func ler(_ quantidade: Int) {
        lidas = min(lidas + quantidade, paginas)
    }
}

var livro = Livro(titulo: "Dom Casmurro", paginas: 200)
livro.ler(50)
print("\(livro.titulo): \(livro.progresso * 100)%")
```
<!-- fim -->
<!-- saida: exemplos/01-struct.swift -->
**O que aparece ao executar:**

```text
Dom Casmurro: 25.0%
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma `struct` é uma forma de biscoito. A forma diz como todo biscoito deve ser. Com uma forma `Livro`, você faz quantos livros quiser.

| Código | O que faz |
|---|---|
| `struct Livro` | Cria a forma chamada `Livro`. |
| `let titulo: String` | Todo livro tem um título, que não muda. |
| `var lidas = 0` | Todo livro começa com zero páginas lidas, e esse número pode mudar. |
| `var progresso: Double { ... }` | Um valor **calculado**. Toda vez que você pergunta, ele faz a conta. |
| `Double(lidas)` | Transforma o número inteiro em número com vírgula. Sem isso, 50 ÷ 200 daria 0. |
| `mutating func ler` | Uma ação do livro. `mutating` avisa: "esta ação muda o livro". |
| `min(lidas + quantidade, paginas)` | Escolhe o **menor** dos dois. Assim ninguém lê mais páginas do que existem. |
| `Livro(titulo: ..., paginas: 200)` | Usa a forma para fazer um livro de verdade. |

**👣 O que acontece, em ordem:**

1. Nasce um livro com 200 páginas e 0 lidas.
2. `ler(50)` compara 50 com 200 e guarda o menor: 50.
3. `progresso` calcula 50 ÷ 200 = 0,25.
4. Vezes 100 dá 25%.

**🧪 Experimente:** Escreva `livro.ler(500)` antes do `print`. O progresso passa de 100%? Explique por quê.

As telas do SwiftUI também são `struct`. Por isso este assunto importa tanto.

## 2. enum: uma lista fechada de opções

Use quando só existem algumas possibilidades. O `switch` obriga você a tratar **todas**: se criar um caso novo, o Xcode mostra onde falta código.

<!-- codigo: exemplos/02-enum.swift -->
**Arquivo:** [`exemplos/02-enum.swift`](exemplos/02-enum.swift)

```swift
// Um enum lista todas as opções possíveis.
enum StatusDoPedido {
    case preparando
    case enviado(codigo: String) // um caso pode carregar dados
    case entregue

    var mensagem: String {
        switch self {
        case .preparando: "Estamos separando seu pedido"
        case .enviado(let codigo): "A caminho. Código: \(codigo)"
        case .entregue: "Pedido entregue"
        }
    }
}

let pedidos: [StatusDoPedido] = [.preparando, .enviado(codigo: "BR123"), .entregue]
for pedido in pedidos {
    print(pedido.mensagem)
}
```
<!-- fim -->
<!-- saida: exemplos/02-enum.swift -->
**O que aparece ao executar:**

```text
Estamos separando seu pedido
A caminho. Código: BR123
Pedido entregue
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um semáforo só pode estar vermelho, amarelo ou verde. Nunca "azul com bolinhas". O `enum` faz isso: lista tudo que é permitido.

| Código | O que faz |
|---|---|
| `enum StatusDoPedido` | Cria uma lista fechada de situações. |
| `case preparando` | Uma das situações possíveis. |
| `case enviado(codigo: String)` | Esta situação leva um bilhete junto: o código de rastreio. |
| `switch self` | `self` é "eu mesmo". O pedido pergunta: "em qual situação eu estou?" |
| `case .enviado(let codigo)` | "Se fui enviado, pegue o bilhete e chame de `codigo`." |
| `[StatusDoPedido]` | Uma lista em que só entram situações de pedido. |
| `.preparando` | O ponto é um atalho para `StatusDoPedido.preparando`. |

**👣 O que acontece, em ordem:**

1. O `for` pega o primeiro pedido, `.preparando`.
2. Pede a `mensagem` dele.
3. O `switch` acha o caso certo e devolve a frase.
4. O mesmo acontece com os outros dois.

**🧪 Experimente:** Acrescente `case cancelado`. O Swift vai mostrar um erro no `switch`. É ele ajudando: "você esqueceu de tratar este caso".

## 3. struct ou class?

![struct faz cópia, class compartilha](imagens/struct-class.svg)

<!-- codigo: exemplos/03-struct-e-class.swift -->
**Arquivo:** [`exemplos/03-struct-e-class.swift`](exemplos/03-struct-e-class.swift)

```swift
struct PontoStruct { var x = 0 }
final class PontoClass { var x = 0 }

// struct: a atribuição faz uma CÓPIA.
let a = PontoStruct()
var b = a
b.x = 10
print("struct -> a: \(a.x), b: \(b.x)")

// class: as duas constantes apontam para o MESMO objeto.
let c = PontoClass()
let d = c
d.x = 10
print("class  -> c: \(c.x), d: \(d.x)")
```
<!-- fim -->
<!-- saida: exemplos/03-struct-e-class.swift -->
**O que aparece ao executar:**

```text
struct -> a: 0, b: 10
class  -> c: 10, d: 10
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** `struct` é tirar xerox de um desenho: você rabisca a cópia e o original fica limpo. `class` é um desenho na lousa: todos olham a mesma lousa, e quem rabisca muda para todos.

| Código | O que faz |
|---|---|
| `struct PontoStruct { var x = 0 }` | Um molde simples, com um número `x`. |
| `final class PontoClass` | Também é um molde, mas compartilhado. `final` impede criar versões filhas dele. |
| `var b = a` | Com `struct`: tira uma **cópia** de `a`. |
| `let d = c` | Com `class`: `d` vira **outro nome** para o mesmo objeto. |
| `b.x = 10` | O ponto entra no objeto e acessa o `x` dele. |

**👣 O que acontece, em ordem:**

1. `b` é cópia, então mudar `b` não mexe em `a`.
2. `a.x` continua 0.
3. `c` e `d` são o mesmo objeto.
4. Ao mudar `d.x`, o `c.x` também mostra 10.

**🧪 Experimente:** Escreva `c.x = 99` antes do último `print`. Qual valor `d.x` terá?

| | `struct` | `class` |
|---|---|---|
| Ao atribuir | Copia | Compartilha o mesmo objeto |
| Use para | Dados e telas | Estado compartilhado entre telas |
| Comece com | **Esta** | Só quando precisar compartilhar |

## 4. Protocolos: um contrato

<!-- codigo: exemplos/04-protocolo.swift -->
**Arquivo:** [`exemplos/04-protocolo.swift`](exemplos/04-protocolo.swift)

```swift
// Um protocolo é um contrato: "quem assinar precisa ter isto".
protocol Forma {
    var nome: String { get }
    func area() -> Double
}

struct Quadrado: Forma {
    let nome = "Quadrado"
    let lado: Double
    func area() -> Double { lado * lado }
}

struct Retangulo: Forma {
    let nome = "Retângulo"
    let base: Double
    let altura: Double
    func area() -> Double { base * altura }
}

let formas: [any Forma] = [Quadrado(lado: 3), Retangulo(base: 2, altura: 5)]
for forma in formas {
    print("\(forma.nome): \(forma.area())")
}
```
<!-- fim -->
<!-- saida: exemplos/04-protocolo.swift -->
**O que aparece ao executar:**

```text
Quadrado: 9.0
Retângulo: 10.0
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Para jogar no time, você precisa ter chuteira e saber chutar. O treinador não quer saber seu nome: ele confere se você cumpre a lista. O **protocolo** é essa lista.

| Código | O que faz |
|---|---|
| `protocol Forma` | Cria a lista de exigências chamada `Forma`. |
| `var nome: String { get }` | Exigência 1: ter um nome que dê para **ler** (*get*). |
| `func area() -> Double` | Exigência 2: saber calcular a própria área. |
| `struct Quadrado: Forma` | "O Quadrado promete cumprir a lista." |
| `[any Forma]` | Uma lista que aceita **qualquer** coisa que cumpra as exigências. |
| `forma.area()` | Cada forma faz a conta do seu próprio jeito. |

**👣 O que acontece, em ordem:**

1. A lista tem um quadrado e um retângulo.
2. O `for` pede a área ao quadrado: 3 × 3 = 9.
3. Depois pede ao retângulo: 2 × 5 = 10.
4. O `for` nem precisa saber qual é qual.

**🧪 Experimente:** Crie um `Triangulo` com base e altura. A área é base × altura ÷ 2. Coloque-o na lista.

`View` é um protocolo. O contrato dele pede uma coisa: ter um `body`.

## 5. Closures: funções sem nome

As chaves `{ }` depois de um `Button` são uma closure: "o que fazer quando tocar".

<!-- codigo: exemplos/05-closures.swift -->
**Arquivo:** [`exemplos/05-closures.swift`](exemplos/05-closures.swift)

```swift
// Closure é uma função sem nome, que pode ser passada adiante.
let dobrar = { (numero: Int) -> Int in numero * 2 }
print(dobrar(4))

let precos = [30.0, 12.5, 99.0, 7.0]

let baratos = precos.filter { preco in preco < 50 }
let comDesconto = baratos.map { $0 * 0.9 } // $0 é o primeiro parâmetro
let ordenados = comDesconto.sorted()
let total = ordenados.reduce(0, +)

print("Baratos: \(baratos)")
print("Ordenados com desconto: \(ordenados)")
print("Total: \(total)")

// Se a closure é o último parâmetro, ela fica fora dos parênteses.
func repetir(_ vezes: Int, acao: () -> Void) {
    for _ in 0..<vezes { acao() }
}

repetir(2) {
    print("Oi!")
}
```
<!-- fim -->
<!-- saida: exemplos/05-closures.swift -->
**O que aparece ao executar:**

```text
8
Baratos: [30.0, 12.5, 7.0]
Ordenados com desconto: [6.3, 11.25, 27.0]
Total: 44.55
Oi!
Oi!
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma função é uma receita no livro, com título. Uma **closure** é uma receita anotada em um papelzinho que você entrega a alguém: "quando chegar a hora, faça isto".

| Código | O que faz |
|---|---|
| `let dobrar = { ... }` | Guarda o papelzinho em um pote chamado `dobrar`. |
| `(numero: Int) -> Int in` | Antes do `in` está o que entra e o que sai. Depois do `in` está o que fazer. |
| `filter { preco in preco < 50 }` | Uma **peneira**: passam só os preços menores que 50. |
| `map { $0 * 0.9 }` | Uma **fábrica**: cada item entra e sai transformado. Vezes 0,9 é 10% de desconto. |
| `$0` | Um apelido curto para "o item da vez". |
| `sorted()` | Coloca em ordem, do menor para o maior. |
| `reduce(0, +)` | Começa em 0 e vai somando tudo, até sobrar um número. |
| `acao: () -> Void` | Recebe um papelzinho que não pede nada e não devolve nada. |
| `for _ in 0..<vezes` | Repete. O `_` diz: "não preciso saber o número da volta". |

**👣 O que acontece, em ordem:**

1. Começamos com 30, 12,5, 99 e 7.
2. A peneira tira o 99.
3. A fábrica dá desconto: 27, 11,25 e 6,3.
4. A ordenação vira 6,3, 11,25 e 27.
5. A soma dá 44,55.

**🧪 Experimente:** Troque `< 50` por `> 10`. Faça a conta no papel e depois confira.

| Função | O que faz |
|---|---|
| `filter` | Fica com os itens que passam no teste |
| `map` | Transforma cada item |
| `sorted` | Ordena |
| `reduce` | Junta tudo em um valor |

## 6. Tratamento de erros

<!-- codigo: exemplos/06-erros.swift -->
**Arquivo:** [`exemplos/06-erros.swift`](exemplos/06-erros.swift)

```swift
enum ErroDeSaque: Error {
    case valorInvalido
    case saldoInsuficiente(falta: Double)
}

func sacar(_ valor: Double, saldo: Double) throws -> Double {
    guard valor > 0 else { throw ErroDeSaque.valorInvalido }
    guard valor <= saldo else {
        throw ErroDeSaque.saldoInsuficiente(falta: valor - saldo)
    }
    return saldo - valor
}

do {
    print("Novo saldo: \(try sacar(30, saldo: 100))")
    print("Novo saldo: \(try sacar(150, saldo: 100))")
} catch ErroDeSaque.saldoInsuficiente(let falta) {
    print("Faltam R$ \(falta)")
} catch {
    print("Erro: \(error)")
}
```
<!-- fim -->
<!-- saida: exemplos/06-erros.swift -->
**O que aparece ao executar:**

```text
Novo saldo: 70.0
Faltam R$ 50.0
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você pede um brinquedo na loja. Pode dar certo, ou o vendedor pode dizer "acabou". Quem pede precisa saber o que fazer nos **dois** casos.

| Código | O que faz |
|---|---|
| `enum ErroDeSaque: Error` | Lista os problemas possíveis. O `: Error` deixa que sejam "lançados". |
| `throws` | Um aviso na função: "cuidado, posso dar errado". |
| `guard valor > 0 else` | O porteiro: só passa se o valor for maior que zero. |
| `throw` | **Lança** o problema para quem chamou, e a função para ali. |
| `do { }` | "Vou tentar fazer isto." |
| `try` | Marca a linha que pode falhar. |
| `catch` | **Pega** o problema lançado e decide o que fazer. |

**👣 O que acontece, em ordem:**

1. Sacar 30 de 100 dá certo: sobram 70.
2. Sacar 150 de 100 não passa pelo porteiro.
3. A função lança `saldoInsuficiente` com o que falta: 50.
4. O programa pula para o `catch` certo e avisa.

**🧪 Experimente:** Tente sacar `-5`. Qual `catch` é usado?

`throws` avisa que a função pode falhar, `try` marca a chamada e `catch` recebe o erro.

## Exercício

Monte um carrinho de compras: um `enum` para a categoria, uma `struct` para o produto e outra para o carrinho, com `adicionar`, `total` e um filtro por categoria.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Pergunte: quais são as **coisas**? Produto, categoria e carrinho.
2. Categoria tem poucas opções fixas: `enum`. Produto guarda dados: `struct`.
3. O carrinho tem uma lista de produtos. `adicionar` muda a lista, então precisa de `mutating`.
4. O total é uma soma: `reduce`. O filtro é uma peneira: `filter`.

<!-- solucao: 01-carrinho.swift -->
**Solução (tente antes de abrir):** [`solucoes/01-carrinho.swift`](solucoes/01-carrinho.swift)
<!-- fim -->

## Teste sua memória

1. O que acontece com o original quando você altera a cópia de uma `struct`?
2. Por que usar `enum` em vez de um texto como `"entregue"`?
3. O que é uma closure?

### Respostas
1. Nada. A cópia é independente.
2. O Swift impede erros de digitação e obriga a tratar todos os casos.
3. Um bloco de código que pode ser guardado e passado adiante.
