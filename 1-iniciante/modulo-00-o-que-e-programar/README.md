# Módulo 00: O que é programar?

**Nível:** começo de tudo · **Tempo sugerido:** 1 hora · **Pré-requisito:** nenhum

Nunca programou? Comece aqui. Neste módulo, a parte mais importante você faz com papel e lápis.

## O computador é um robô muito obediente

Imagine um robô que faz **exatamente** o que você diz. Ele é rápido e não se cansa. Mas não adivinha nada.

Se você disser "faça um sanduíche", ele fica parado. Ele não sabe o que é isso. Você precisa explicar:

1. Pegue duas fatias de pão.
2. Coloque queijo em uma delas.
3. Ponha a outra fatia por cima.

Essa lista é um **programa**. Escrever a lista é **programar**.

## Os quatro superpoderes

Todo programa, do mais simples ao maior jogo, usa quatro ideias:

![Os quatro superpoderes: ordem, memória, escolha e repetição](imagens/superpoderes.svg)

| Superpoder | Na vida real | Em Swift |
|---|---|---|
| **Ordem** | Primeiro a meia, depois o sapato | Uma linha depois da outra |
| **Memória** | Anotar o placar do jogo | `var pontos = 0` |
| **Escolha** | **Se** chover, levo guarda-chuva | `if` e `else` |
| **Repetição** | Pular corda 10 vezes | `for` |

## Seu primeiro programa

Abra o **Terminal** (aperte `⌘ espaço` e digite "Terminal"). Entre na pasta deste módulo e escreva:

```bash
swift exemplos/01-robo.swift
```

> **Dica:** para entrar na pasta, digite `cd ` (com um espaço no fim), arraste a pasta do Finder para o Terminal e aperte `return`. Se o comando `swift` não existir, instale primeiro o Xcode, no módulo 01.

<!-- codigo: exemplos/01-robo.swift -->
**Arquivo:** [`exemplos/01-robo.swift`](exemplos/01-robo.swift)

```swift
print("O robô acordou")

let passos = 3

for passo in 1...passos {
    print("Passo \(passo)")
}

let chegouNaPorta = true

if chegouNaPorta {
    print("Abrir a porta")
} else {
    print("Continuar andando")
}

print("Fim")
```
<!-- fim -->
<!-- saida: exemplos/01-robo.swift -->
**O que aparece ao executar:**

```text
O robô acordou
Passo 1
Passo 2
Passo 3
Abrir a porta
Fim
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** você está dando ordens a um robô, uma por linha.

| Código | O que faz |
|---|---|
| `print("...")` | Manda o robô **falar**. O texto fica entre aspas. |
| `let passos = 3` | Manda o robô **lembrar** que `passos` vale 3. |
| `for passo in 1...passos` | Manda **repetir**: uma vez para 1, uma para 2 e uma para 3. |
| `{ }` | As chaves abraçam as ordens que ficam juntas. |
| `\(passo)` | Coloca o número da vez dentro da frase. |
| `true` | Quer dizer "sim". O contrário é `false`, "não". |
| `if chegouNaPorta` | Manda **escolher**: "se chegou na porta, faça isto". |
| `else` | "Se não, faça este outro." |

**👣 O que acontece, em ordem:**

1. O robô diz que acordou
2. Guarda o número 3
3. Repete a ordem três vezes
4. Olha se chegou na porta: sim
5. Abre a porta e **não** lê a parte do `else`
6. Diz "Fim"

> **Apareceu um aviso *"will never be executed"*?** Tudo bem. O Swift percebeu que uma parte do `if` nunca será usada, porque a resposta já está escrita no programa. É só um aviso, não um erro.

**🧪 Experimente:** troque 3 por 5. Depois troque `true` por `false`. Antes de executar, escreva no papel o que o robô vai dizer.

## Seja você o robô

Leia este programa e escreva no papel o que ele mostra. Só depois confira.

```swift
var balas = 5
balas = balas - 2
balas = balas + 1
print(balas)
```

| Linha | Quanto vale `balas` |
|---|---|
| `var balas = 5` | 5 |
| `balas = balas - 2` | 3 |
| `balas = balas + 1` | 4 |
| `print(balas)` | Mostra **4** |

Fazer essa tabela é o melhor truque para entender qualquer código. Quando travar em um módulo, volte a ele.

> **O sinal `=` não é o da matemática.** Aqui ele significa "**guarde**". `balas = balas - 2` se lê: "pegue o que há em balas, tire 2 e guarde de volta".

## Errar faz parte

O computador vai mostrar mensagens em vermelho muitas vezes. Isso acontece todo dia com programadores experientes. A mensagem não é uma bronca: é o robô dizendo "não entendi esta linha".

Os erros mais comuns no começo:

| Errado | Certo | Motivo |
|---|---|---|
| `Print("Oi")` | `print("Oi")` | Letra maiúscula e minúscula são diferentes |
| `print("Oi)` | `print("Oi")` | Faltou fechar as aspas |
| `print("Oi"` | `print("Oi")` | Faltou fechar o parêntese |

Regra de ouro: **tudo que abre precisa fechar**.

## Exercício

Escreva o programa do sanduíche: pegar o pão, colocar duas fatias de queijo (repetição), decidir se leva tomate (escolha) e fechar.

### 🪜 Precisa de uma ajudinha?

1. Escreva os passos em português, no papel.
2. Troque cada passo por um `print`.
3. No queijo, use `for`.
4. No tomate, use `if` e `else`.

<!-- solucao: 01-sanduiche.swift -->
**Solução (tente antes de abrir):** [`solucoes/01-sanduiche.swift`](solucoes/01-sanduiche.swift)
<!-- fim -->

## Teste sua memória

1. O que é um programa?
2. Quais são os quatro superpoderes?
3. O que `=` significa em Swift?

### Respostas
1. Uma lista de ordens para o computador seguir.
2. Ordem, memória, escolha e repetição.
3. "Guarde este valor."
