# Parte 2: Preparar o app

Antes de viajar, você confere mala, passagem e documento. Aqui é igual: 30 minutos de conferência evitam dias de espera.

## 1. Identidade no Xcode

Clique no projeto azul → target do app → **General** e **Signing & Capabilities**.

| Campo | O que colocar | Atenção |
|---|---|---|
| Display Name | Nome curto, abaixo do ícone | Nomes longos são cortados |
| Bundle Identifier | `com.seunome.nomedoapp` | [Não muda](https://developer.apple.com/help/app-store-connect/reference/app-information/app-information/) depois do primeiro build enviado |
| Version | `1.0.0` | Número público |
| Build | `1` | Aumente a **cada** envio |
| Minimum Deployments | iOS 18 ou outro | Quanto menor, mais aparelhos e mais testes |
| Team | Sua conta paga | Não use "Personal Team" |
| Automatically manage signing | Ligado | O Xcode cuida dos certificados |

A Apple [exige](https://developer.apple.com/news/upcoming-requirements/) o SDK do iOS 26 ou mais novo, com Xcode 26 ou superior. Ela já anunciou o SDK do iOS 27 a partir de [abril de 2027](https://developer.apple.com/news/?id=k1mtkt1k). O Xcode 27 atende aos dois.

## 2. Ícone

- PNG de **1024 × 1024**, quadrado. A Apple arredonda os cantos.
- Sem transparência.
- Sem texto pequeno. Olhe em tamanho real, no iPhone.
- Desenho seu. Não imite o ícone de outro app nem os da Apple.

## 3. Permissões

Todo recurso sensível precisa de uma frase explicando o motivo, na aba **Info** do target. Sem a frase, o app **fecha** ao pedir acesso.

| Recurso | Chave | Exemplo bom |
|---|---|---|
| Câmera | `NSCameraUsageDescription` | "Use a câmera para fotografar o recibo e anexá-lo à despesa." |
| Localização | `NSLocationWhenInUseUsageDescription` | "Sua localização mostra as farmácias abertas perto de você." |
| Microfone | `NSMicrophoneUsageDescription` | "O microfone grava suas notas de voz." |

| Errado | Por quê |
|---|---|
| "Precisamos da câmera." | Não diz para quê |
| Pedir tudo na primeira tela | A pessoa ainda não sabe o motivo |
| Travar o app se ela negar | Ofereça outro caminho, como digitar o endereço |

**Só peça o que usa.** Para escolher uma foto, use o `PhotosPicker`: ele não precisa de acesso à galeria toda.

## 4. Privacidade: três lugares que precisam combinar

![Política, formulário e manifesto devem dizer o mesmo](imagens/privacidade.svg)

| Onde | O que é |
|---|---|
| **Política de privacidade** | Página no seu site, com link na loja **e dentro do app** |
| **Formulário "App Privacy"** | Perguntas no App Store Connect |
| **`PrivacyInfo.xcprivacy`** | Arquivo dentro do projeto |

A política deve dizer: quais dados você coleta, como, para quê, com quem compartilha, por quanto tempo guarda e como pedir a exclusão.

**Bibliotecas contam.** Firebase, anúncios e estatísticas podem coletar dados. Muitas também [precisam de manifesto e assinatura](https://developer.apple.com/support/third-party-SDK-requirements/) próprios. Use versões atuais.

**Inteligência artificial:** se você envia dados pessoais a uma IA de terceiros, precisa avisar e pedir permissão antes ([regra 5.1.2](https://developer.apple.com/app-store/review/guidelines/#data-use-and-sharing)).

**Rastreamento:** para seguir a pessoa por apps e sites de outras empresas, é obrigatório pedir pelo App Tracking Transparency. Não prenda funções a esse "sim".

## 5. Se o app tem conta de usuário

- [ ] Dá para usar sem login o que não depende de conta.
- [ ] Há **Apagar conta** dentro do app, fácil de achar.
- [ ] A exclusão remove a conta e os dados. [Só desativar não basta](https://developer.apple.com/support/offering-account-deletion-in-your-app/).
- [ ] Login com Google ou Facebook vem com uma opção equivalente que proteja a privacidade, como **Iniciar sessão com a Apple** (regra 4.8, com exceções).

```swift
struct ApagarContaView: View {
    @State private var confirmando = false
    let apagar: () async -> Void

    var body: some View {
        Button("Apagar minha conta", role: .destructive) {
            confirmando = true
        }
        .confirmationDialog(
            "Apagar a conta e todos os dados? Isso não pode ser desfeito.",
            isPresented: $confirmando,
            titleVisibility: .visible
        ) {
            Button("Apagar tudo", role: .destructive) {
                Task { await apagar() }
            }
        }
    }
}
```

## 6. Criptografia

O envio pergunta se o app usa criptografia. Se você usa só a que já vem no sistema da Apple, a tabela oficial diz que [nenhum documento é necessário](https://developer.apple.com/help/app-store-connect/reference/app-information/export-compliance-documentation-for-encryption). O projeto do módulo 18 já responde isso com a chave `ITSAppUsesNonExemptEncryption` em `NO`. Se você incluiu criptografia própria ou de terceiros, responda com cuidado e consulte essa tabela.

## 7. Teste como o revisor

Apague o app do iPhone, instale de novo e faça:

- [ ] Primeiro uso, sem nenhum dado salvo.
- [ ] Sem internet e com internet lenta.
- [ ] Negando **todas** as permissões.
- [ ] Modo escuro e letra no tamanho máximo.
- [ ] Em um iPad, mesmo que o app seja só para iPhone. A Apple espera que ele [funcione lá](https://developer.apple.com/app-store/review/guidelines/#hardware-compatibility).
- [ ] Na versão mais nova do iOS.
- [ ] Cada botão e cada link, um por um.
- [ ] Compra, cancelamento e **restaurar compras**, se houver.

Para testar a versão final, vá em **Product → Scheme → Edit Scheme → Run** e troque **Debug** por **Release**. Depois volte para Debug.

> **Aconteceu neste curso:** o app final funcionava com `⌘ R`, mas não compilava em Release. Só um build de Release mostrou o erro. Faça o seu cedo.
