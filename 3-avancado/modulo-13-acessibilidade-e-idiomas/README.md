# Módulo 13: Um app para todos

**Nível:** avançado · **Tempo sugerido:** 4 a 6 horas · **Pré-requisito:** módulo 05

Pessoas usam o iPhone com letra grande, no escuro, em outro idioma ou ouvindo a tela. O SwiftUI já faz boa parte do trabalho.

## 1. Acessibilidade

<!-- codigo: exemplos/AcessivelView.swift -->
**Arquivo:** [`exemplos/AcessivelView.swift`](exemplos/AcessivelView.swift)

```swift
import SwiftUI

struct AcessivelView: View {
    @Environment(\.dynamicTypeSize) private var tamanhoDoTexto
    @State private var favorito = false

    var body: some View {
        // Com letra muito grande, troca a linha por uma coluna.
        let layout = tamanhoDoTexto.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 12))
            : AnyLayout(HStackLayout(spacing: 12))

        layout {
            Image(systemName: "cup.and.saucer.fill")
                .font(.largeTitle)
                .foregroundStyle(.brown)
                .accessibilityHidden(true) // decoração: o VoiceOver pula

            VStack(alignment: .leading) {
                Text("Café coado").font(.headline)
                Text("Pronto em 5 minutos").foregroundStyle(.secondary)
            }
            // Lido de uma vez só: "Café coado, Pronto em 5 minutos".
            .accessibilityElement(children: .combine)

            Button {
                favorito.toggle()
            } label: {
                Image(systemName: favorito ? "heart.fill" : "heart")
                    .font(.title2)
                    .frame(minWidth: 44, minHeight: 44) // área de toque
            }
            // Sem isto, o VoiceOver não explica para que serve o ícone.
            .accessibilityLabel(favorito ? "Remover dos favoritos" : "Favoritar")
        }
        .padding()
        .background(.brown.opacity(0.12), in: .rect(cornerRadius: 20))
        .padding()
    }
}

#Preview("Normal") {
    AcessivelView()
}

#Preview("Letra grande") {
    AcessivelView().dynamicTypeSize(.accessibility3)
}
```
<!-- fim -->
<!-- telas: AcessivelView, AcessivelView-letra-grande, AcessivelView-escuro -->
<p align="center" class="telas">
  <img src="imagens/AcessivelView.png" alt="Tela do exemplo AcessivelView no iPhone" width="230">
  <img src="imagens/AcessivelView-letra-grande.png" alt="Tela do exemplo AcessivelView-letra-grande no iPhone" width="230">
  <img src="imagens/AcessivelView-escuro.png" alt="Tela do exemplo AcessivelView-escuro no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Feche os olhos e peça a alguém que leia a tela para você. Se ela disser só "botão", você não sabe para que serve. As etiquetas deste exemplo resolvem isso.

| Código | O que faz |
|---|---|
| `@Environment(\.dynamicTypeSize)` | Pergunta ao iPhone qual tamanho de letra a pessoa escolheu. |
| `isAccessibilitySize` | "É um dos tamanhos muito grandes?" |
| `AnyLayout(...)` | Guarda um jeito de arrumar: em linha ou em coluna. |
| `.accessibilityHidden(true)` | O leitor de tela pula este item, que é só enfeite. |
| `.accessibilityElement(children: .combine)` | Junta os textos e lê tudo de uma vez. |
| `.accessibilityLabel(...)` | O nome falado do botão. |
| `minWidth: 44, minHeight: 44` | Garante um espaço bom para o dedo. |

**👣 O que acontece, em ordem:**

1. O app pergunta o tamanho da letra.
2. Normal: arruma em linha.
3. Muito grande: arruma em coluna, para caber.
4. O VoiceOver lê "Café coado, Pronto em 5 minutos" e depois "Favoritar".

**🧪 Experimente:** Ligue o VoiceOver no seu iPhone e use o app de olhos fechados por um minuto.

O **VoiceOver** lê a tela em voz alta. Para testar no iPhone: **Ajustes → Acessibilidade → VoiceOver**.

### Lista de conferência

- [ ] Todo botão só com ícone tem `accessibilityLabel`.
- [ ] A área de toque tem pelo menos 44 × 44 pontos.
- [ ] A tela funciona com a maior letra.
- [ ] A cor não é o único sinal. Use também ícone ou texto.
- [ ] O texto tem bom contraste nos modos claro e escuro.

## 2. Vários idiomas

<!-- codigo: exemplos/IdiomasView.swift -->
**Arquivo:** [`exemplos/IdiomasView.swift`](exemplos/IdiomasView.swift)

```swift
import SwiftUI

struct IdiomasView: View {
    private let data = Date(timeIntervalSince1970: 1_798_200_000)

    var body: some View {
        VStack(spacing: 16) {
            // O SwiftUI procura estes textos no arquivo Localizable.xcstrings.
            Text("Bem-vindo").font(.largeTitle).bold()
            Text("Escolha um produto")

            // Datas e valores seguem a região do usuário.
            Text(data, format: .dateTime.day().month(.wide).year())
            Text(1999.9, format: .currency(code: "BRL"))
        }
    }
}

#Preview("Inglês") {
    IdiomasView().environment(\.locale, Locale(identifier: "en"))
}
```
<!-- fim -->
<!-- telas: IdiomasView-pt, IdiomasView-en -->
<p align="center" class="telas">
  <img src="imagens/IdiomasView-pt.png" alt="Tela do exemplo IdiomasView-pt no iPhone" width="230">
  <img src="imagens/IdiomasView-en.png" alt="Tela do exemplo IdiomasView-en no iPhone" width="230">
</p>
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** Um tradutor fica do lado da tela. Você escreve em português, e ele procura no caderno se há tradução para o idioma da pessoa.

| Código | O que faz |
|---|---|
| `Text("Bem-vindo")` | O texto também é a **chave** para procurar a tradução. |
| `Localizable.xcstrings` | O caderno de traduções. |
| `Date(timeIntervalSince1970: ...)` | Uma data fixa, contada em segundos desde 1970. |
| `.dateTime.day().month(.wide).year()` | Pede dia, mês por extenso e ano. A ordem muda conforme o país. |
| `.environment(\.locale, ...)` | Finge que o iPhone está em outro idioma, para testar. |

**👣 O que acontece, em ordem:**

1. O iPhone está em inglês.
2. O SwiftUI procura "Bem-vindo" no caderno.
3. Acha "Welcome" e mostra.
4. A data vira "December 25, 2026".

**🧪 Experimente:** Acrescente o espanhol no catálogo: "Bienvenido".

Como fazer no Xcode:

1. **File → New → File from Template → String Catalog**, com o nome `Localizable`.
2. No projeto, aba **Info → Localizations**, clique em **+** e escolha o idioma.
3. Compile com `⌘ B`. O Xcode reúne os textos no catálogo.
4. Preencha as traduções. O exemplo pronto está em `laboratorio/Laboratorio/Localizable.xcstrings`.

> **Nunca monte datas e preços à mão.** Use `.formatted()` ou `format:`. Cada região escreve de um jeito.

## Exercício

Crie uma avaliação de 1 a 5 estrelas que o VoiceOver trate como um único controle ajustável.

### 🪜 Precisa de uma ajudinha?

Leia uma dica por vez e tente de novo antes da próxima.

1. Guarde a nota em `@State`.
2. Desenhe cinco estrelas com `ForEach(1...5, ...)`. Pinte as que são menores ou iguais à nota.
3. Junte tudo em um só item com `.accessibilityElement(children: .ignore)`.
4. Diga o nome, o valor e como aumentar ou diminuir.

<!-- solucao: AvaliacaoView -->
**Resultado esperado:**

<p align="center" class="telas">
  <img src="imagens/AvaliacaoView.png" alt="Resultado esperado do exercício" width="230">
</p>

**Solução (tente antes de abrir):** [`solucoes/AvaliacaoView.swift`](solucoes/AvaliacaoView.swift)
<!-- fim -->

## Teste sua memória

1. Por que um botão só com ícone precisa de `accessibilityLabel`?
2. Qual o tamanho mínimo da área de toque?

### Respostas
1. Sem ele, o VoiceOver não consegue explicar para que o botão serve.
2. 44 × 44 pontos.
