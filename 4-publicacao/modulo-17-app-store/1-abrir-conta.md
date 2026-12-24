# Parte 1: Abrir a conta na Apple

## Primeiro: você já precisa pagar?

| Quero... | Conta gratuita | Conta paga |
|---|---|---|
| Aprender e usar o simulador | Sim | Sim |
| Testar no meu iPhone | Sim, o app expira em 7 dias | Sim |
| Usar o TestFlight | Não | Sim |
| Publicar na App Store | Não | Sim |

> **Dica:** pague só quando o app estiver quase pronto. O ano começa a contar na compra, e a taxa do ano corrente [não é reembolsada](https://developer.apple.com/help/account/membership/renewal) se você cancelar.

## Pessoa física ou empresa?

| | Pessoa física | Organização |
|---|---|---|
| Nome que aparece na loja | **Seu nome civil** | O nome jurídico da empresa |
| D-U-N-S | Não precisa | Obrigatório |
| Site público | Não é exigido na inscrição | Obrigatório, funcionando e no domínio da empresa. Só rede social não serve |
| E-mail | O seu | No domínio da empresa |
| Quem inscreve | Você, maior de idade | Dono ou alguém com autoridade legal para assinar |
| Equipe | Só você tem os poderes do titular | Papéis diferentes para cada pessoa |

**E o MEI?** A Apple não cita o MEI. O mais próximo é o "empresário individual", que ela orienta a se inscrever como **pessoa física**. Nome fantasia [não é aceito](https://developer.apple.com/help/account/membership/program-enrollment/) como nome de organização. Na dúvida, pergunte ao suporte antes de pagar.

**Tem menos de 18 anos?** Um responsável pode se inscrever com a própria conta.

> **Pense antes:** como pessoa física, seu nome completo fica público na loja. Alguns tipos de app também exigem organização, como VPN e carteira de criptomoedas.

## Passo a passo: pessoa física

### Antes de começar

- [ ] Conta Apple com **autenticação de dois fatores**: no iPhone, Ajustes → seu nome → Início de Sessão e Segurança.
- [ ] **Nome e sobrenome iguais aos do documento.** Sem apelido, sem nome de empresa.
- [ ] Endereço físico completo, telefone e e-mail atualizados. Caixa postal não é aceita.
- [ ] Documento com foto em mãos, dentro da validade.
- [ ] Um cartão **em seu nome**, liberado para compra internacional.

### Caminho A: pelo app Apple Developer

1. Instale o app **Apple Developer** no iPhone, iPad ou Mac compatível. O aparelho precisa de senha, Touch ID ou Face ID, e do iCloud conectado.
2. Abra **Conta** e entre.
3. Toque em **Inscrever-se agora** e em **Continuar**.
4. Digite o nome civil e o telefone.
5. Fotografe o documento: luz boa, sem reflexo, com as quatro pontas visíveis. A Apple aceita passaporte na maioria das regiões e outros documentos em algumas.
6. Escolha **Pessoa física** e leia o contrato.
7. Toque em **Assinar** e pague. Saldo de cartão-presente [não vale](https://developer.apple.com/support/app-account/).

Use o **mesmo aparelho** do começo ao fim. Por este caminho, a assinatura renova sozinha.

### Caminho B: pelo site

1. Abra [developer.apple.com/programs/enroll](https://developer.apple.com/programs/enroll/) e clique em **Start Your Enrollment**.
2. Entre com a conta Apple e confira os dados.
3. Escolha **Individual / Sole Proprietor**.
4. Aceite o contrato e siga para a compra.
5. Pague com cartão **seu**. Com cartão de outra pessoa, a Apple atrasa a inscrição e pede cópia do documento.
6. Anote o **Enrollment ID**. O suporte vai pedi-lo.

A cobrança pode ser em dólar, com impostos e taxas do cartão. A Apple mostra o valor final na compra. O material da Apple que consultei não confirma, pelo nome, se o Brasil usa os dois caminhos. Se um não aparecer, use o outro.

## Passo a passo: organização

1. Procure o **D-U-N-S** da empresa na [ferramenta da Apple](https://developer.apple.com/help/account/membership/D-U-N-S/). É um número mundial de identificação de empresas.
2. Se não existir, solicite. Os dados precisam ser **idênticos** aos do registro da empresa.
3. Espere até 5 dias úteis pelo número e mais 2 para a Apple recebê-lo.
4. Deixe o site da empresa no ar, com o mesmo nome jurídico.
5. Inscreva-se com um e-mail da empresa.
6. Atenda aos pedidos da Apple. Ela pode pedir uma referência ou documentos.
7. Só depois da aprovação aparece o link para pagar.

## O que trava a inscrição

| Problema | Como evitar |
|---|---|
| Apelido ou nome de empresa nos campos de nome | Use o nome civil |
| Cartão de outra pessoa | Use o seu |
| Endereço incompleto ou caixa postal | Atualize a conta antes |
| Dados da empresa diferentes no D-U-N-S | Corrija o cadastro **antes** de se inscrever |
| Site fora do ar ou só rede social | Publique uma página simples no domínio |
| Trocar de aparelho no meio | Termine no mesmo |
| Pagou e não ativou em 24 h | Fale com o suporte e informe o Enrollment ID |

Suporte: [developer.apple.com/contact](https://developer.apple.com/contact/). **Não crie várias contas** para tentar de novo: isso dificulta a verificação.

## Depois da aprovação

1. Entre no [App Store Connect](https://appstoreconnect.apple.com).
2. Abra **Business** e aceite os contratos pendentes. Só o titular da conta pode aceitar.
3. App gratuito: pode seguir. App pago ou com compras: aceite o **Paid Apps Agreement** e preencha banco e impostos.
4. No Xcode, **Settings → Accounts**, entre com essa conta.

> **Cuidado com o vencimento.** Se a assinatura vencer, seus apps [saem da loja](https://developer.apple.com/help/account/membership/renewal). Quem já instalou continua usando. Ao renovar, os gratuitos voltam em até 24 horas. Coloque um lembrete 30 dias antes.

**Proteja a conta:** nunca passe sua senha a um prestador. Convide a pessoa em **Users and Access**, com o menor papel que resolva.
