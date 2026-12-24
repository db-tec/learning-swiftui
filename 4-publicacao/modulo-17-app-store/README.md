# Módulo 17: TestFlight e App Store

**Nível:** publicação · **Tempo sugerido:** 1 a 2 semanas, contando as esperas · **Pré-requisito:** módulo 15

Publicar é como inscrever um bolo em um concurso. Você faz a inscrição (conta), segue o regulamento (regras), entrega o bolo na caixa certa (envio) e o jurado prova (revisão). Um bolo ótimo na caixa errada também é devolvido.

![Conta, preparação, envio, TestFlight, revisão, publicação](imagens/publicacao.svg)

## As seis partes

| Parte | Responde |
|---|---|
| [1. Abrir a conta](1-abrir-conta.md) | Como me inscrevo? Pessoa física ou empresa? O que trava? |
| [2. Preparar o app](2-preparar-app.md) | O que ajustar no Xcode antes de enviar? |
| [3. Cadastrar e enviar](3-cadastrar-e-enviar.md) | Onde clico, campo por campo? |
| [4. Regras da Apple](4-regras-da-apple.md) | O que é exigido e proibido? |
| [5. Recusas e bloqueios](5-recusas-e-bloqueios.md) | O que pode dar errado e como resolver? |
| [6. Depois de publicar](6-depois-de-publicar.md) | Como atualizar e manter o app no ar? |

## Quanto custa e quanto demora

| Item | Custo | Tempo |
|---|---|---|
| Conta gratuita | Zero | Na hora |
| Conta de pessoa física | [99 dólares por ano](https://developer.apple.com/programs/enroll/) | Sem prazo oficial. Se nada chegar em 24 h após a compra, fale com o suporte |
| Conta de empresa | 99 dólares por ano | Número D-U-N-S: [até 5 dias úteis, mais 2 para a Apple receber](https://developer.apple.com/help/account/membership/D-U-N-S/). Depois vem a verificação |
| Revisão do app | Incluída | [Ao menos 50% em menos de 24 h e 90% em menos de 48 h](https://developer.apple.com/distribute/app-review/) |

## As dez regras que mais evitam problemas

1. Inscreva-se com seu **nome civil completo**, igual ao documento, e pague com **seu próprio cartão**.
2. Publique o site com privacidade e suporte **antes** de enviar.
3. Teste o app em um iPhone real, a partir de uma instalação nova.
4. Não deixe texto de exemplo, link quebrado nem botão sem função.
5. Se houver login, entregue uma conta de teste que funcione e deixe o servidor ligado.
6. Se o app cria conta, ele precisa **apagar** a conta por dentro.
7. Peça permissões só na hora do uso e explique o motivo.
8. Conteúdo digital é vendido pela compra da Apple, salvo as exceções previstas.
9. Capturas e descrição mostram o que o app **realmente** faz.
10. Nunca esconda uma função do revisor. Isso pode custar a conta.

*Regras conferidas em 24/12/2026, com as diretrizes atualizadas em 16/10/2026. Elas mudam: confira as [diretrizes](https://developer.apple.com/app-store/review/guidelines/) e os [próximos requisitos](https://developer.apple.com/news/upcoming-requirements/) antes de cada envio.*

## Teste sua memória

1. Qual a diferença entre versão e build?
2. Um app que guarda tudo no aparelho coleta dados?
3. O que é obrigatório quando o app permite criar conta?

### Respostas

1. A versão é o número público. O build identifica cada envio.
2. Não, segundo a definição da Apple, se nada for enviado para fora.
3. Permitir apagar a conta dentro do app.
