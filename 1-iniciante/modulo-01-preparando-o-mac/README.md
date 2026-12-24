# Módulo 01: Preparando o Mac

**Nível:** iniciante · **Tempo sugerido:** 1 a 2 horas · **Pré-requisito:** [módulo 00](../modulo-00-o-que-e-programar/README.md)

Ao final você terá criado um projeto e visto seu primeiro app funcionando.

## O que é cada coisa

| Nome | O que é | Comparação |
|---|---|---|
| **Swift** | A linguagem de programação da Apple | O idioma que você escreve |
| **SwiftUI** | O conjunto de peças para montar telas com Swift | As peças de montar |
| **Xcode** | O programa onde você escreve, testa e publica | A oficina |
| **Simulador** | Um iPhone virtual dentro do Mac | O manequim de prova |
| **Preview** | A tela desenhada ao lado do código | O espelho |

## Passo a passo: criar o projeto

1. Abra o **Xcode**. Se ainda não tiver, instale pela Mac App Store.
2. Escolha **Create New Project** (ou menu **File → New → Project**).
3. Na aba **iOS**, selecione **App** e clique em **Next**.
4. Preencha **Product Name** com `MeuPrimeiroApp`.
5. Em **Organization Identifier**, use algo como `com.seunome`. Junto com o nome do produto, ele forma o *Bundle Identifier*, a identidade única do app.
6. Confira se **Interface** está em **SwiftUI** e **Language** em **Swift**. Clique em **Next** e escolha a pasta.

![Esquema das áreas do Xcode](imagens/xcode.svg)

*Desenho simplificado. A aparência muda um pouco entre versões do Xcode.*

## Atalhos que você vai usar todo dia

| Atalho | O que faz |
|---|---|
| `⌘ R` | Executa o app no simulador |
| `⌘ B` | Compila sem abrir o app |
| `⌘ .` | Para o app |
| `⌥ ⌘ P` | Atualiza o preview |
| `⌘ ⇧ K` | Limpa a compilação |
| `⌘ clique` | Mostra ações para o item clicado |

## Seu primeiro código

Abra `ContentView.swift`, apague o conteúdo e **digite** o código abaixo. Digitar ajuda mais do que copiar. Se o nome da struct for diferente de `ContentView`, troque também em `MeuPrimeiroAppApp.swift`.

<!-- codigo: exemplos/PrimeiraTelaView.swift -->
**Arquivo:** [`exemplos/PrimeiraTelaView.swift`](exemplos/PrimeiraTelaView.swift)

```swift
import SwiftUI

struct PrimeiraTelaView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "swift")
                .font(.system(size: 80))
                .foregroundStyle(.orange)

            Text("Olá, SwiftUI!")
                .font(.largeTitle)
                .bold()

            Text("Meu primeiro app")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    PrimeiraTelaView()
}
```
<!-- fim -->
<!-- telas: PrimeiraTelaView -->
<p align="center" class="telas">
  <img src="imagens/PrimeiraTelaView.png" alt="Tela do exemplo PrimeiraTelaView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** A tela é uma folha em branco e você cola adesivos nela. O `VStack` é uma fita que cola um adesivo embaixo do outro.

| Código | O que faz |
|---|---|
| `import SwiftUI` | Abre a caixa de peças de tela. Sem isso, o Swift não sabe o que é `Text`. |
| `struct PrimeiraTelaView: View` | Cria uma peça nova com o nome `PrimeiraTelaView`. O `: View` promete: "isto aparece na tela". |
| `var body: some View` | O "corpo" da peça: o que ela mostra. `some View` quer dizer "alguma coisa que aparece na tela". |
| `VStack(spacing: 16)` | Empilha de cima para baixo e deixa 16 pontos de espaço entre os itens. |
| `Image(systemName: "swift")` | Mostra um ícone pronto da Apple, escolhido pelo nome. |
| `.font(.system(size: 80))` | Muda o tamanho do ícone ou do texto. Aqui, 80 pontos. |
| `.foregroundStyle(.orange)` | Pinta o item de laranja. |
| `Text("Olá, SwiftUI!")` | Escreve um texto. As aspas dizem onde ele começa e termina. |
| `.bold()` | Deixa o texto em negrito. |
| `.foregroundStyle(.secondary)` | Usa um cinza suave, bom para textos menos importantes. |
| `.padding()` | Coloca um respiro em volta, para nada encostar na borda. |

**👣 O que acontece, em ordem:**

1. O iPhone pede: "o que devo mostrar?".
2. O `body` responde: "uma pilha com três itens".
3. O SwiftUI desenha o ícone, o título e a frase, nessa ordem.

**🧪 Experimente:** Troque `.orange` por `.blue`. Depois troque `"swift"` por `"heart.fill"`. O que mudou?

> **Ideia principal:** no SwiftUI você descreve **como a tela deve ser**. Você não dá ordens do tipo "desenhe isto, depois mova aquilo".

## Rodar no seu iPhone

1. Conecte o iPhone ao Mac e toque em **Confiar**.
2. No Xcode, abra **Settings → Accounts** e entre com sua conta Apple. A conta gratuita basta para testar.
3. No projeto, abra **Signing & Capabilities** e selecione seu **Team**.
4. No iPhone, ative **Ajustes → Privacidade e Segurança → Modo Desenvolvedor**.
5. Escolha o iPhone no topo do Xcode e aperte `⌘ R`.

Com a conta gratuita, a instalação [vale por 7 dias](https://developer.apple.com/support/compare-memberships/). Depois disso, basta executar de novo pelo Xcode.

## Quando algo dá errado

| Sintoma | O que tentar |
|---|---|
| O preview não aparece | `⌥ ⌘ P`; se não resolver, `⌘ B` e leia o erro em vermelho |
| "Cannot find ... in scope" | O nome está escrito diferente ou falta um `import` |
| "Signing requires a development team" | Selecione o Team em Signing & Capabilities |
| Erro sem explicação clara | `⌘ ⇧ K` e depois `⌘ B` |

## Exercício

Crie uma tela de apresentação com outro ícone, seu nome, uma frase e sua meta em letra pequena. Procure ícones no app gratuito [SF Symbols](https://developer.apple.com/sf-symbols/).

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Copie o exemplo e troque uma coisa por vez: primeiro o ícone, depois o nome, depois a frase.
2. Para a meta, crie mais um `Text` no fim da pilha.
3. Deixe a letra pequena com `.font(.footnote)`.

<!-- solucao: ApresentacaoView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/ApresentacaoView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/ApresentacaoView.swift`](solucoes/ApresentacaoView.swift)
<!-- fim -->

## Teste sua memória

1. Qual a diferença entre Swift e SwiftUI?
2. Para que serve o `body`?
3. Qual atalho executa o app?

### Respostas
1. Swift é a linguagem. SwiftUI é o conjunto de peças para criar telas com ela.
2. Descrever o que aparece na tela.
3. `⌘ R`.
