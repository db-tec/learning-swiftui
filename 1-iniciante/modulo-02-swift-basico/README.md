# Módulo 02: Swift básico

**Nível:** iniciante · **Tempo sugerido:** 4 a 6 horas · **Pré-requisito:** módulo 01

Aqui você aprende a linguagem, sem telas. É a base de tudo que vem depois.

## Como executar

Há dois jeitos. No Terminal, dentro da pasta deste módulo:

```bash
swift exemplos/01-variaveis.swift
```

Ou no Xcode: **File → New → Playground**, modelo **Blank**, e digite o código lá.

## 1. Guardar valores

Uma variável é uma caixa com etiqueta. Use `let` quando o valor não muda e `var` quando muda. **Comece sempre com `let`**: o Swift avisa se precisar de `var`.

![let é uma caixa trancada e var é uma caixa aberta](imagens/caixas.svg)

<!-- codigo: exemplos/01-variaveis.swift -->
**Arquivo:** [`exemplos/01-variaveis.swift`](exemplos/01-variaveis.swift)

```swift
let nome = "Ana"          // let: valor fixo, não pode mudar
var idade = 29            // var: valor que pode mudar
let altura: Double = 1.68 // tipo escrito de forma explícita
let estudando = true      // Bool: verdadeiro ou falso

idade = idade + 1

print("Olá, \(nome)!")
print("Idade: \(idade), altura: \(altura)")
print("Está estudando? \(estudando)")
print("Tipo de idade: \(type(of: idade))")
```
<!-- fim -->
<!-- saida: exemplos/01-variaveis.swift -->
**O que aparece ao executar:**

```text
Olá, Ana!
Idade: 30, altura: 1.68
Está estudando? true
Tipo de idade: Int
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma variável é um pote com etiqueta. A etiqueta é o nome e o que está dentro é o valor. O pote `let` foi fechado com cola. O pote `var` tem tampa e você pode trocar o que está dentro.

| Código | O que faz |
|---|---|
| `let nome = "Ana"` | Cria um pote fechado chamado `nome` e guarda o texto `Ana`. |
| `var idade = 29` | Cria um pote com tampa chamado `idade` e guarda o número 29. |
| `let altura: Double = 1.68` | O `: Double` diz o tipo do pote: só entra número com vírgula. No código, a vírgula é um **ponto**. |
| `true` | Significa "verdadeiro", ou "sim". O contrário é `false`. |
| `idade = idade + 1` | Pega o que está em `idade` (29), soma 1 e guarda o resultado (30) de volta. |
| `print(...)` | Escreve uma mensagem para você, programador. Ela aparece no console, não na tela do app. |
| `\(nome)` | Abre o pote `nome` e coloca o conteúdo no meio do texto. |
| `type(of: idade)` | Pergunta: "que tipo de coisa está guardada aqui?" |
| `//` | Tudo depois de `//` é um bilhete para pessoas. O computador ignora. |

**👣 O que acontece, em ordem:**

1. O computador lê **uma linha por vez, de cima para baixo**.
2. Ele cria os quatro potes.
3. Troca 29 por 30.
4. Escreve as quatro mensagens.

**🧪 Experimente:** Escreva `nome = "Bia"` no fim do arquivo e execute. O Swift reclama, porque o pote `let` está fechado. Troque `let` por `var` e tente de novo.

| Tipo | Guarda | Exemplo |
|---|---|---|
| `String` | Texto | `"Ana"` |
| `Int` | Número inteiro | `29` |
| `Double` | Número com casas decimais | `1.68` |
| `Bool` | Verdadeiro ou falso | `true` |

`\(nome)` coloca um valor dentro do texto. Isso se chama **interpolação**.

## 2. Tomar decisões

<!-- codigo: exemplos/02-decisoes.swift -->
**Arquivo:** [`exemplos/02-decisoes.swift`](exemplos/02-decisoes.swift)

```swift
let temperatura = 31

if temperatura >= 30 {
    print("Está quente")
} else if temperatura >= 18 {
    print("Está agradável")
} else {
    print("Está frio")
}

let dia = "sábado"

switch dia {
case "sábado", "domingo":
    print("Fim de semana")
default:
    print("Dia útil")
}

// && significa "e", || significa "ou", ! significa "não"
let temIngresso = true
let maiorDeIdade = false
print("Pode entrar? \(temIngresso && maiorDeIdade)")
```
<!-- fim -->
<!-- saida: exemplos/02-decisoes.swift -->
**O que aparece ao executar:**

```text
Está quente
Fim de semana
Pode entrar? false
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É como sair de casa. **Se** está chovendo, leve guarda-chuva. **Senão**, leve boné. O programa olha a situação e escolhe **um** caminho.

| Código | O que faz |
|---|---|
| `if temperatura >= 30` | "**Se** a temperatura for maior ou igual a 30, faça o que está entre as chaves." |
| `else if temperatura >= 18` | "**Senão, se** for maior ou igual a 18..." Só é lido quando o primeiro `if` deu "não". |
| `else` | "**Senão**": o caminho para todo o resto. |
| `{ }` | As chaves marcam o começo e o fim de um grupo de linhas. |
| `switch dia` | Olha o valor de `dia` e procura o `case` igual. Bom para muitas opções. |
| `case "sábado", "domingo":` | "Caso seja um destes dois..." |
| `default:` | "Se não for nenhum dos casos acima..." |
| `&&` | "**E**": só dá verdadeiro quando os **dois** lados são verdadeiros. |

**👣 O que acontece, em ordem:**

1. `temperatura` vale 31.
2. 31 é maior ou igual a 30? **Sim**.
3. Escreve "Está quente" e pula os outros caminhos.
4. `dia` é "sábado", então escreve "Fim de semana".
5. Tem ingresso (sim) **e** é maior de idade (não)? A resposta é `false`.

**🧪 Experimente:** Mude 31 para 20 e depois para 10. Antes de executar, diga em voz alta o que vai aparecer.

Ao executar, o Swift mostra o aviso *"will never be executed"*. Ele percebeu que `temperatura` é sempre 31 e que os outros caminhos nunca rodam. É só um aviso: troque o valor e veja o resultado mudar.

> **Cuidado:** `=` guarda um valor e `==` compara dois valores.

## 3. Coleções e repetição

<!-- codigo: exemplos/03-colecoes-e-repeticao.swift -->
**Arquivo:** [`exemplos/03-colecoes-e-repeticao.swift`](exemplos/03-colecoes-e-repeticao.swift)

```swift
// Array: lista em ordem. A primeira posição é 0.
var frutas = ["maçã", "banana", "uva"]
frutas.append("manga")

print("Primeira: \(frutas[0])")
print("Total: \(frutas.count)")

for fruta in frutas {
    print("- \(fruta)")
}

// Dictionary: pares de chave e valor.
let precos = ["café": 5.0, "pão": 1.5]
if let precoDoCafe = precos["café"] {
    print("Café custa R$ \(precoDoCafe)")
}

// Set: conjunto sem repetição.
let numeros: Set = [1, 2, 2, 3, 3]
print("Números diferentes: \(numeros.count)")

for numero in 1...3 {
    print("Volta \(numero)")
}
```
<!-- fim -->
<!-- saida: exemplos/03-colecoes-e-repeticao.swift -->
**O que aparece ao executar:**

```text
Primeira: maçã
Total: 4
- maçã
- banana
- uva
- manga
Café custa R$ 5.0
Números diferentes: 3
Volta 1
Volta 2
Volta 3
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O `Array` é uma fila de crianças: cada uma tem seu lugar. O `Dictionary` é uma agenda: você procura o nome e acha o telefone. O `Set` é um álbum de figurinhas sem repetidas.

| Código | O que faz |
|---|---|
| `var frutas = [...]` | Cria uma fila com três textos. Os colchetes `[ ]` marcam a lista. |
| `frutas.append("manga")` | Coloca "manga" **no fim** da fila. *Append* quer dizer "acrescentar". |
| `frutas[0]` | Pega o primeiro item. O computador começa a contar do **zero**. |
| `frutas.count` | Conta quantos itens existem. |
| `for fruta in frutas` | "**Para cada** fruta da lista, faça isto." O bloco se repete uma vez por item. |
| `precos["café"]` | Procura "café" na agenda. Pode não achar, por isso usamos `if let`. |
| `if let precoDoCafe = ...` | "Se achou, guarde em `precoDoCafe` e entre no bloco." |
| `let numeros: Set` | Cria um conjunto. Os números repetidos somem. |
| `for numero in 1...3` | Conta 1, 2 e 3. Os três pontos `...` significam "até, incluindo o último". |

**👣 O que acontece, em ordem:**

1. A lista começa com 3 frutas e ganha mais uma: são 4.
2. O `for` pega "maçã", escreve, volta e pega "banana", até acabar.
3. No `Set`, `1, 2, 2, 3, 3` vira só `1, 2, 3`.

**🧪 Experimente:** Troque `1...3` por `1..<3`. O sinal `<` significa "para antes do último". Quantas voltas aparecem agora?

| Coleção | Quando usar |
|---|---|
| `Array` | A ordem importa. É a mais usada. |
| `Dictionary` | Você procura por uma chave, como uma palavra no dicionário. |
| `Set` | Não pode haver repetição. |

> **Cuidado:** `frutas[10]` em uma lista com 4 itens **fecha o app**. Prefira `for` ou confira `count`.

## 4. Funções

Uma função é uma receita com nome: recebe ingredientes (parâmetros) e entrega um resultado.

<!-- codigo: exemplos/04-funcoes.swift -->
**Arquivo:** [`exemplos/04-funcoes.swift`](exemplos/04-funcoes.swift)

```swift
// "nome" é o parâmetro; "-> String" é o tipo da resposta.
func saudacao(nome: String) -> String {
    return "Olá, \(nome)!"
}

// O "_" deixa chamar sem escrever o nome do parâmetro.
func dobro(_ numero: Int) -> Int {
    numero * 2 // com uma única linha, "return" é opcional
}

// "de" é usado por quem chama; "valor" é usado aqui dentro.
func desconto(de valor: Double, porcentagem: Double = 10) -> Double {
    valor - (valor * porcentagem / 100)
}

print(saudacao(nome: "Bruno"))
print(dobro(21))
print(desconto(de: 200))
print(desconto(de: 200, porcentagem: 25))
```
<!-- fim -->
<!-- saida: exemplos/04-funcoes.swift -->
**O que aparece ao executar:**

```text
Olá, Bruno!
42
180.0
150.0
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma função é uma máquina de suco. Você coloca a fruta (**parâmetro**), a máquina trabalha e sai o suco (**retorno**). Você constrói a máquina uma vez e usa quantas vezes quiser.

| Código | O que faz |
|---|---|
| `func saudacao` | Constrói uma máquina chamada `saudacao`. Construir ainda não liga a máquina. |
| `(nome: String)` | A entrada: precisa receber um texto, que lá dentro se chama `nome`. |
| `-> String` | A saída: a máquina devolve um texto. Leia a seta como "devolve". |
| `return` | Entrega o resultado e termina a função. |
| `_ numero: Int` | O `_` deixa você chamar `dobro(21)` sem escrever o nome `numero`. |
| `*` | Sinal de vezes. A divisão é `/`. |
| `porcentagem: Double = 10` | Se você não disser a porcentagem, a máquina usa 10. |
| `saudacao(nome: "Bruno")` | Agora sim: liga a máquina com o nome "Bruno". |

**👣 O que acontece, em ordem:**

1. `desconto(de: 200)` começa com `valor` 200 e `porcentagem` 10.
2. Calcula 200 × 10 ÷ 100 = 20.
3. Faz 200 − 20 = 180.
4. Devolve 180, e o `print` mostra.

**🧪 Experimente:** Crie a função `triplo`. Teste com 5. O resultado deve ser 15.

## 5. Opcionais: quando pode não haver valor

Este é o tema que mais confunde no começo. Um opcional é uma caixa que **pode estar vazia**. Vazio, em Swift, chama-se `nil`.

![Opcional: caixa com valor ou caixa vazia](imagens/opcional.svg)

<!-- codigo: exemplos/05-opcionais.swift -->
**Arquivo:** [`exemplos/05-opcionais.swift`](exemplos/05-opcionais.swift)

```swift
// String? quer dizer: "um texto ou nada (nil)".
var apelido: String? = nil

// ?? oferece um valor reserva.
print("Apelido: \(apelido ?? "sem apelido")")

apelido = "Bia"

// if let só entra no bloco se houver valor.
if let apelido {
    print("Achei: \(apelido)")
}

// Int("abc") pode falhar, por isso devolve Int?.
func somarUm(ao texto: String) -> String {
    guard let numero = Int(texto) else {
        return "'\(texto)' não é um número"
    }
    return "\(numero + 1)"
}

print(somarUm(ao: "41"))
print(somarUm(ao: "abc"))
```
<!-- fim -->
<!-- saida: exemplos/05-opcionais.swift -->
**O que aparece ao executar:**

```text
Apelido: sem apelido
Achei: Bia
42
'abc' não é um número
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Você recebe uma caixa de presente fechada. Pode haver um brinquedo ou pode estar vazia. Antes de brincar, você precisa **abrir e olhar**. O `?` avisa: "esta caixa pode estar vazia".

| Código | O que faz |
|---|---|
| `String?` | Uma caixa que pode ter um texto ou estar vazia. |
| `nil` | "Vazio", "nada". Não é zero nem texto em branco: é ausência de valor. |
| `apelido ?? "sem apelido"` | "Use o apelido. Se a caixa estiver vazia, use este outro texto." |
| `if let apelido` | Abre a caixa. Se houver algo, entra no bloco com o valor já fora da caixa. |
| `Int(texto)` | Tenta transformar texto em número. `"41"` vira 41. `"abc"` não dá, então vem `nil`. |
| `guard let numero = ... else` | Um porteiro: "sem número, você não passa". Ele sai da função pelo `return`. |
| `"\(numero + 1)"` | Faz a conta e coloca o resultado em um texto. |

**👣 O que acontece, em ordem:**

1. `somarUm(ao: "41")` tenta converter "41" e consegue.
2. O porteiro deixa passar.
3. 41 + 1 = 42.
4. Com "abc", a conversão falha.
5. O porteiro manda sair com a mensagem "não é um número".

**🧪 Experimente:** Chame `somarUm(ao: "9")` e `somarUm(ao: "nove")`. Qual dos dois funciona? Por quê?

| Forma | Leia assim |
|---|---|
| `if let x` | "Se houver valor, use aqui dentro" |
| `guard let x else { return }` | "Se não houver valor, saia já" |
| `x ?? reserva` | "Use x; se estiver vazio, use a reserva" |
| `x!` | "Tenho certeza." Se errar, o app fecha. **Evite.** |

## Exercícios

1. **Média:** crie uma função que recebe notas e devolve a média, ou `nil` se a lista estiver vazia. Outra função informa "Aprovado" (7 ou mais) ou "Recuperação".
2. **FizzBuzz:** de 1 a 15, mostre `Fizz` nos múltiplos de 3, `Buzz` nos de 5, `FizzBuzz` nos de ambos e o número nos demais. Dica: `%` dá o resto da divisão.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. **Média:** comece com um pote `soma` valendo 0.
2. Passe por cada nota com `for` e some no pote.
3. Divida a soma por `notas.count`. Antes, use `guard` para a lista vazia.
4. **FizzBuzz:** um número é múltiplo de 3 quando `numero % 3 == 0`.
5. Teste primeiro "3 e 5 juntos" (`% 15`). Se deixar por último, o `if` de 3 responde antes.

<!-- solucao: 01-media.swift, 02-fizzbuzz.swift -->
**Solução (tente antes de abrir):** [`solucoes/01-media.swift`](solucoes/01-media.swift), [`solucoes/02-fizzbuzz.swift`](solucoes/02-fizzbuzz.swift)
<!-- fim -->

## Teste sua memória

1. Quando usar `let` e quando usar `var`?
2. O que significa `String?`
3. O que `??` faz?

### Respostas
1. `let` para o que não muda; `var` para o que muda.
2. Um texto ou nada (`nil`).
3. Oferece um valor reserva quando o opcional está vazio.
