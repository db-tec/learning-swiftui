# Parte 6: Depois de publicar

## No dia do lançamento

1. Clique em **Release This Version**. Pode levar até 24 horas para aparecer em todos os países.
2. Baixe da loja, como uma pessoa comum, e teste.
3. Troque o botão "Em breve" do seu site pelo link do app.
4. Avise quem ajudou nos testes.

## Rotina

| Quando | O que fazer |
|---|---|
| Todo dia, na primeira semana | Ver falhas em **Xcode → Organizer → Crashes** e ler avaliações |
| Toda semana | Responder dúvidas e anotar pedidos |
| Todo mês | Corrigir erros e publicar uma melhoria |
| Em junho | Ver as novidades da WWDC |
| Em setembro | Testar no iOS novo **antes** do lançamento |
| Todo ano | Renovar a conta e revisar a política de privacidade |

## Publicar uma atualização

1. Aumente a **Version** (`1.0.0` → `1.0.1` para correção, `1.1.0` para novidade) e o **Build**.
2. No App Store Connect, clique em **+** ao lado da plataforma e crie a versão.
3. Escreva **What's New**. "Correções" só serve quando foram mesmo só correções.
4. Teste atualizar **por cima** da versão antiga, com dados salvos.
5. Envie para revisão.

### Liberar aos poucos

Marque **Phased Release**. Quem tem atualização automática recebe em 7 dias:

| Dia | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| Pessoas | 1% | 2% | 5% | 10% | 20% | 50% | 100% |

Achou um erro grave? **Pause**, por até 30 dias no total. Não existe botão de "voltar à versão anterior": é preciso enviar uma versão nova.

## Pedir avaliações do jeito certo

```swift
import StoreKit
import SwiftUI

struct MetaConcluidaView: View {
    @Environment(\.requestReview) private var pedirAvaliacao

    var body: some View {
        Text("Você completou 7 dias seguidos!")
            .task {
                try? await Task.sleep(for: .seconds(2))
                guard !Task.isCancelled else { return }
                pedirAvaliacao()
            }
    }
}
```

- Peça depois de um **momento bom**, nunca na abertura.
- O sistema mostra o pedido [até 3 vezes em 365 dias](https://developer.apple.com/app-store/ratings-and-reviews/).
- Não crie uma janela própria de estrelas nem ofereça prêmio.
- Responda às críticas com calma e sem expor dados da pessoa.

## Por que um app sai do ar

| Motivo | Como evitar |
|---|---|
| Assinatura vencida | Lembrete 30 dias antes |
| Contrato novo não aceito | Entre no App Store Connect todo mês |
| App fecha ao abrir | [Remoção imediata](https://developer.apple.com/support/app-store-improvements/). Teste em cada iOS novo |
| Abandono | Sem atualização em 3 anos **e** quase sem downloads: a Apple avisa e dá 90 dias |
| Site de privacidade fora do ar | Abra os links uma vez por mês |
| Denúncia de direitos autorais | Só use material seu ou licenciado |

## Se quiser ganhar dinheiro

- Aceite o **Paid Apps Agreement** e preencha dados bancários e fiscais.
- Inscreva-se no [Small Business Program](https://developer.apple.com/app-store/small-business-program/) se recebe até 1 milhão de dólares por ano. A comissão fica menor, mas **não é automática**: é preciso se inscrever.
- Converse com um contador sobre impostos no Brasil.
