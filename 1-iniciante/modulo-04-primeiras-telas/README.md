# Módulo 04: Primeiras telas

**Nível:** iniciante · **Tempo sugerido:** 4 a 6 horas · **Pré-requisito:** módulos 01 a 03

Hora de usar as peças básicas: texto, imagem e botão.

> **Veja funcionando:** abra `laboratorio/Laboratorio.xcodeproj`, aperte `⌘ R` e escolha o exemplo na lista.

## 1. Textos

<!-- codigo: exemplos/TextosView.swift -->
**Arquivo:** [`exemplos/TextosView.swift`](exemplos/TextosView.swift)

```swift
import SwiftUI

struct TextosView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Título grande").font(.largeTitle)
            Text("Título em negrito").font(.title2).bold()
            Text("Texto comum do app")
            Text("Texto secundário").foregroundStyle(.secondary)
            Text("Colorido e itálico").italic().foregroundStyle(.purple)
            Text("Aceita **negrito** e *itálico* com Markdown")
            Text(1234.5, format: .currency(code: "BRL"))
            Text("Um texto longo quebra a linha sozinho, mas você pode limitar a quantidade de linhas exibidas na tela.")
                .lineLimit(1)
        }
        .padding()
    }
}

#Preview {
    TextosView()
}
```
<!-- fim -->
<!-- telas: TextosView -->
<p align="center" class="telas">
  <img src="imagens/TextosView.png" alt="Tela do exemplo TextosView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É como escrever um cartaz. O título é grande, o recado é médio e a observação é pequena. Os estilos `.largeTitle` e `.caption` são os tamanhos da sua canetinha.

| Código | O que faz |
|---|---|
| `VStack(alignment: .leading)` | Empilha e alinha tudo no **começo** da linha, à esquerda. |
| `.font(.title2)` | Escolhe um tamanho pronto. Do maior para o menor: `largeTitle`, `title`, `title2`, `title3`, `headline`, `body`, `caption`. |
| `.italic()` | Deixa a letra inclinada. |
| `**negrito**` | Dentro de um `Text`, dois asteriscos de cada lado deixam em negrito. |
| `format: .currency(code: "BRL")` | Transforma 1234.5 em dinheiro: R$ 1.234,50. |
| `.lineLimit(1)` | Permite no máximo uma linha. O que sobra vira "…". |

**👣 O que acontece, em ordem:**

1. O SwiftUI cria oito textos.
2. Aplica em cada um os ajustes escritos logo abaixo dele.
3. Empilha todos, alinhados à esquerda.

**🧪 Experimente:** Apague `.lineLimit(1)` e veja o texto inteiro aparecer.

Prefira estilos prontos, como `.title` e `.headline`, a tamanhos fixos. Eles crescem quando a pessoa aumenta a letra do iPhone.

## 2. Imagens

O **SF Symbols** traz milhares de ícones prontos. Use `Image(systemName:)`. Para fotos suas, arraste o arquivo para **Assets** e use `Image("nome")`.

<!-- codigo: exemplos/ImagensView.swift -->
**Arquivo:** [`exemplos/ImagensView.swift`](exemplos/ImagensView.swift)

```swift
import SwiftUI

struct ImagensView: View {
    var body: some View {
        VStack(spacing: 32) {
            HStack(spacing: 24) {
                Image(systemName: "heart.fill").foregroundStyle(.red)
                Image(systemName: "star.fill").foregroundStyle(.yellow)
                Image(systemName: "leaf.fill").foregroundStyle(.green)
            }
            .font(.system(size: 44))

            Image(systemName: "mountain.2.fill")
                .resizable()          // permite mudar o tamanho
                .scaledToFit()        // mantém a proporção
                .frame(width: 180)
                .padding(30)
                .foregroundStyle(.white)
                .background(.teal)
                .clipShape(.rect(cornerRadius: 24))

            Label("Localização", systemImage: "mappin.and.ellipse")
                .font(.title2)
        }
    }
}

#Preview {
    ImagensView()
}
```
<!-- fim -->
<!-- telas: ImagensView -->
<p align="center" class="telas">
  <img src="imagens/ImagensView.png" alt="Tela do exemplo ImagensView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Uma foto é como um adesivo de borracha. Primeiro você avisa que ele pode esticar (`resizable`), depois diz para não deformar (`scaledToFit`) e só então escolhe o tamanho (`frame`).

| Código | O que faz |
|---|---|
| `HStack(spacing: 24)` | Coloca os três ícones lado a lado. |
| `.font(.system(size: 44)) no HStack` | Vale para **todos** os ícones de dentro, de uma vez. |
| `.resizable()` | "Esta imagem pode mudar de tamanho." |
| `.scaledToFit()` | "Mas sem esticar nem amassar." |
| `.frame(width: 180)` | "A largura é 180 pontos." |
| `.background(.teal)` | Pinta atrás do item. |
| `.clipShape(.rect(cornerRadius: 24))` | Recorta com uma tesoura em forma de retângulo de cantos redondos. |
| `Label("...", systemImage: "...")` | Um texto com ícone, já arrumados juntos. |

**👣 O que acontece, em ordem:**

1. A montanha recebe permissão para mudar de tamanho.
2. Fica com 180 de largura.
3. Ganha espaço em volta.
4. O fundo é pintado.
5. Os cantos são recortados.

**🧪 Experimente:** Apague a linha `.scaledToFit()` e coloque `.frame(width: 180, height: 60)`. A montanha amassou?

## 3. Botões

Todo botão tem um **rótulo** e uma **ação**. A palavra `@State` aparece aqui pela primeira vez: ela guarda um valor que muda na tela. O módulo 06 explica em detalhes.

<!-- codigo: exemplos/BotoesView.swift -->
**Arquivo:** [`exemplos/BotoesView.swift`](exemplos/BotoesView.swift)

```swift
import SwiftUI

struct BotoesView: View {
    @State private var mensagem = "Toque em um botão"

    var body: some View {
        VStack(spacing: 20) {
            Text(mensagem).font(.headline)

            Button("Simples") {
                mensagem = "Você tocou em Simples"
            }

            Button("Destaque") {
                mensagem = "Você tocou em Destaque"
            }
            .buttonStyle(.borderedProminent)

            Button("Favoritar", systemImage: "heart") {
                mensagem = "Adicionado aos favoritos"
            }
            .buttonStyle(.bordered)
            .tint(.pink)

            Button("Apagar", role: .destructive) {
                mensagem = "Apagado"
            }
            .buttonStyle(.bordered)

            Button("Desativado") { }
                .buttonStyle(.borderedProminent)
                .disabled(true)
        }
        .controlSize(.large)
    }
}

#Preview {
    BotoesView()
}
```
<!-- fim -->
<!-- telas: BotoesView -->
<p align="center" class="telas">
  <img src="imagens/BotoesView.png" alt="Tela do exemplo BotoesView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O botão é uma campainha. O texto diz para que serve. O que está entre as chaves `{ }` acontece **só quando alguém toca**.

| Código | O que faz |
|---|---|
| `@State private var mensagem` | Um pote especial: quando muda, a tela se atualiza sozinha. |
| `Text(mensagem)` | Mostra o que está no pote. Repare: sem aspas, porque é o nome do pote. |
| `Button("Simples") { ... }` | Cria um botão. Dentro das chaves está a ação. |
| `mensagem = "..."` | Troca o conteúdo do pote quando tocam no botão. |
| `.buttonStyle(.borderedProminent)` | Botão cheio e colorido, para a ação principal. |
| `.buttonStyle(.bordered)` | Botão com fundo suave, para ações comuns. |
| `.tint(.pink)` | Muda a cor do botão. |
| `role: .destructive` | Avisa que a ação apaga algo. O sistema usa vermelho. |
| `.disabled(true)` | Desliga o botão. Ele fica cinza e não responde. |
| `.controlSize(.large)` | Deixa todos os botões de dentro maiores. |

**👣 O que acontece, em ordem:**

1. A tela abre com "Toque em um botão".
2. Você toca em Destaque.
3. A ação troca o texto guardado em `mensagem`.
4. O SwiftUI percebe e redesenha a frase.

**🧪 Experimente:** Faça um botão chamado "Meu nome", que mostre o seu nome quando tocado.

## 4. A ordem dos modificadores importa

Cada modificador embrulha o resultado do anterior, como camadas de papel de presente.

![A ordem de padding e background](imagens/ordem.svg)

<!-- codigo: exemplos/OrdemModificadoresView.swift -->
**Arquivo:** [`exemplos/OrdemModificadoresView.swift`](exemplos/OrdemModificadoresView.swift)

```swift
import SwiftUI

struct OrdemModificadoresView: View {
    var body: some View {
        VStack(spacing: 40) {
            VStack {
                Text("Fundo com espaço")
                    .padding(24)          // 1º cria o espaço
                    .background(.yellow)  // 2º pinta tudo, inclusive o espaço
                Text("padding → background").font(.caption)
            }

            VStack {
                Text("Fundo colado")
                    .background(.yellow)  // 1º pinta só o texto
                    .padding(24)          // 2º cria espaço sem cor em volta
                Text("background → padding").font(.caption)
            }
        }
        .font(.title2)
    }
}

#Preview {
    OrdemModificadoresView()
}
```
<!-- fim -->
<!-- telas: OrdemModificadoresView -->
<p align="center" class="telas">
  <img src="imagens/OrdemModificadoresView.png" alt="Tela do exemplo OrdemModificadoresView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Pense em um presente. Se você enche a caixa de papel picado e **depois** embrulha, o embrulho cobre tudo. Se embrulha primeiro, o papel picado fica do lado de fora.

| Código | O que faz |
|---|---|
| `.padding(24)` | Acrescenta 24 pontos de espaço em volta. |
| `.background(.yellow)` | Pinta o que existe **até aquele momento**. |
| `.font(.caption)` | Letra pequena, para legendas. |

**👣 O que acontece, em ordem:**

1. No exemplo de cima, o texto ganha espaço em volta.
2. Depois a tinta cobre o texto **e** o espaço.
3. No exemplo de baixo, a tinta cobre só o texto.
4. O espaço entra depois e fica sem cor.

**🧪 Experimente:** Use `.padding().background(.yellow).padding().background(.red)`. Quantas molduras aparecem?

## 5. Criar peças reutilizáveis

Repetiu um trecho? Transforme em uma view com propriedades.

<!-- codigo: exemplos/CartaoPerfilView.swift -->
**Arquivo:** [`exemplos/CartaoPerfilView.swift`](exemplos/CartaoPerfilView.swift)

```swift
import SwiftUI

struct CartaoPerfilView: View {
    // Propriedades tornam a view reutilizável.
    let nome: String
    let profissao: String
    var cor: Color = .indigo

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 56))
                .foregroundStyle(cor)

            VStack(alignment: .leading) {
                Text(nome).font(.title3).bold()
                Text(profissao).foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(cor.opacity(0.12), in: .rect(cornerRadius: 20))
    }
}

struct EquipeView: View {
    var body: some View {
        VStack(spacing: 12) {
            CartaoPerfilView(nome: "Ana Souza", profissao: "Desenvolvedora")
            CartaoPerfilView(nome: "Bruno Lima", profissao: "Designer", cor: .orange)
            CartaoPerfilView(nome: "Carla Dias", profissao: "Produto", cor: .green)
        }
        .padding()
    }
}

#Preview {
    EquipeView()
}
```
<!-- fim -->
<!-- telas: CartaoPerfilView -->
<p align="center" class="telas">
  <img src="imagens/CartaoPerfilView.png" alt="Tela do exemplo CartaoPerfilView no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** É um crachá em branco. O desenho é sempre o mesmo, e você só preenche o nome, a profissão e a cor.

| Código | O que faz |
|---|---|
| `let nome: String` | Um espaço em branco que **precisa** ser preenchido. |
| `var cor: Color = .indigo` | Um espaço que já vem preenchido. Você troca se quiser. |
| `Spacer()` | Uma mola invisível: empurra o conteúdo para a esquerda. |
| `cor.opacity(0.12)` | A mesma cor, bem clarinha. 0 é invisível e 1 é cor cheia. |
| `in: .rect(cornerRadius: 20)` | O formato do fundo: retângulo de cantos redondos. |
| `CartaoPerfilView(nome: ..., profissao: ...)` | Preenche um crachá e coloca na tela. |

**👣 O que acontece, em ordem:**

1. `EquipeView` pede três crachás.
2. Cada um recebe seus dados.
3. O desenho é escrito uma vez e usado três.

**🧪 Experimente:** Acrescente um crachá com seu nome e sua cor favorita.

## Erros comuns

| Erro | Correção |
|---|---|
| A imagem fica enorme ou não muda de tamanho | `.resizable()` vem **antes** de `.frame()` |
| A foto fica esticada | Acrescente `.scaledToFit()` |
| O ícone não aparece | Confira o nome no app SF Symbols |

## Exercício

Faça um cartão de visita com foto (ou ícone), nome, profissão, telefone e e-mail. Crie uma view separada para as linhas de contato.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Desenhe o cartão no papel e conte os itens de cima para baixo.
2. Tudo cabe em um `VStack`.
3. As duas linhas de contato são iguais, só mudam ícone e texto: crie uma peça.
4. Pinte a tela toda com `.frame(maxWidth: .infinity, maxHeight: .infinity)` antes do `.background`.

<!-- solucao: CartaoDeVisitaView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/CartaoDeVisitaView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/CartaoDeVisitaView.swift`](solucoes/CartaoDeVisitaView.swift)
<!-- fim -->

## Teste sua memória

1. Por que `.padding().background()` é diferente de `.background().padding()`?
2. Por que preferir `.title` a um tamanho fixo?

### Respostas
1. No primeiro, a cor cobre também o espaço. No segundo, o espaço é criado depois e fica sem cor.
2. Porque respeita o tamanho de letra escolhido pela pessoa.
