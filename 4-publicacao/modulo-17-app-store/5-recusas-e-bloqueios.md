# Parte 5: Recusas e bloqueios

## Respire: recusa é comum

Em 2025, a Apple [avaliou](https://www.apple.com/legal/app-store/transparency/2025/) 9.100.620 envios e recusou 2.093.244, cerca de 23%. Muitos apps recusados foram corrigidos e aprovados. O maior grupo de recusas foi o capítulo Desempenho.

| Situação | Gravidade | O que acontece |
|---|---|---|
| **Metadata Rejected** | Baixa | Corrigir texto ou imagem |
| **Rejected** | Média | Corrigir o app e reenviar |
| **App removido** | Alta | Sai da loja até ser corrigido |
| **Conta encerrada** | Gravíssima | Você perde o acesso ao programa |

## As recusas mais comuns

[Mais de 40%](https://developer.apple.com/distribute/app-review/) dos problemas não resolvidos são da regra **2.1: app incompleto**.

| O revisor diz... | O que houve | Como resolver |
|---|---|---|
| 2.1: o app fechou | Falha no aparelho dele | Baixe o relatório da mensagem e teste em aparelho real, com instalação nova |
| 2.1: não conseguimos entrar | Senha errada ou servidor desligado | Teste a conta em outro aparelho e reenvie os dados |
| 2.1: precisamos de informações | Falta explicar algo | Responda com passos e um vídeo curto |
| 2.1: não achamos a compra | Produto não configurado | Confira a compra no App Store Connect e diga onde ela fica |
| 2.3.3: capturas | Não mostram o app em uso | Refaça com telas reais |
| 2.3: descrição | Promete o que não existe | Retire ou implemente |
| 3.1.1: pagamento | Venda digital por fora | Use a compra da Apple |
| 4.2: função mínima | Parece um site | Acrescente recursos úteis no aparelho |
| 4.3: repetido | Igual a muitos outros | Mostre o diferencial no app, não só no texto |
| 5.1.1: permissão | Frase vaga ou acesso sem necessidade | Reescreva ou retire |
| 5.1.1(v): conta | Falta apagar a conta | Implemente e informe o caminho |
| 5.1.2: rastreamento | O formulário diz que rastreia, mas não há pedido | Corrija o formulário ou o app |
| 5.2: direitos | Marca ou imagem alheia | Troque ou envie a autorização |

## Fui recusado. E agora?

1. **Leia tudo**, inclusive capturas e anexos. Anote o número da regra.
2. **Leia a regra original**, não só o resumo.
3. **Reproduza** no mesmo aparelho e versão do iOS informados.
4. **Decida:** corrigir, explicar ou contestar.
5. **Responda** no App Store Connect: abra o app, clique nos problemas pendentes, em **Resolve** e em **Reply to App Review**. São até 4.000 caracteres, com anexos.
6. **Reenvie.** Mudou o código? Aumente o build.

### Modelo: corrigi

```text
Olá! Obrigado pela revisão.

Sobre a regra 5.1.1(v): incluímos a exclusão de conta no build 7.
Caminho: Ajustes > Conta > Apagar minha conta.
A ação remove a conta e todos os dados em nosso servidor.

Segue um vídeo com o passo a passo. Fico à disposição.
```

### Modelo: preciso entender

```text
Olá! Quero corrigir o ponto da regra 4.2.

Hoje o app oferece: (1) registro sem internet, (2) lembretes
e (3) gráfico semanal.

Vocês podem indicar qual parte pareceu insuficiente?
```

| Faça | Não faça |
|---|---|
| Seja educado e específico | Reenviar igual, esperando outro revisor |
| Mostre o caminho até a correção | Discutir com raiva |
| Mande um vídeo curto | Esconder o problema |
| Corrija tudo de uma vez | Corrigir um item e ignorar os outros |

Recusas repetidas pela mesma regra **deixam a revisão mais lenta**.

### Outros caminhos

| Caminho | Quando usar |
|---|---|
| **Appeal** (recurso) | Você cumpre a regra e consegue provar. Só [um por envio recusado](https://developer.apple.com/distribute/app-review/) |
| **Meet with App Review** | Conversa por vídeo, de 30 minutos |
| **Expedited Review** | Erro grave no ar ou evento com data. Abusar faz a Apple negar os próximos pedidos |
| **Bug fix** | O app já está na loja: a correção pode passar, e o outro ponto fica para a próxima versão. Não vale para problemas legais ou de segurança |

## O que pode bloquear a conta

Aqui não é erro de iniciante: é quebra de confiança. Em 2025, a Apple encerrou 193.035 contas de desenvolvedor, quase todas por fraude.

- Esconder uma função do revisor e ligar depois.
- Enganar pessoas ou roubar dados.
- Comprar avaliações, baixar em massa ou manipular o ranking.
- Copiar ou se passar por outro app ou empresa.
- Enviar dezenas de apps quase iguais.
- Usar documentos ou identidade falsos.
- Repetir a mesma violação depois de avisado.

A Apple [diz](https://developer.apple.com/app-store/review/guidelines/) que quem tenta enganar o sistema tem os apps removidos e é expulso do programa.

### Como se proteger

- [ ] Não empreste nem alugue sua conta. Você responde pelo que for publicado.
- [ ] Desconfie de quem oferece dinheiro para publicar o app dele na sua conta.
- [ ] Não compre "pacotes de avaliações".
- [ ] Guarde as licenças de imagens, sons e fontes.
- [ ] Mantenha e-mail e telefone atualizados e leia os avisos da Apple.
- [ ] Liga ou desliga funções pelo servidor? Conte isso nas notas.

**A conta foi encerrada?** Leia o motivo no e-mail e use o recurso indicado nele, com fatos e documentos. Não abra outra conta para contornar: isso piora o caso.
