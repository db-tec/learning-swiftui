# Parte 3: Cadastrar e enviar

Os nomes de botões estão em inglês, como na documentação. Seu painel pode aparecer em português.

## 1. Criar a ficha do app

No [App Store Connect](https://appstoreconnect.apple.com): **Apps → + → New App**.

| Campo | O que colocar |
|---|---|
| Platforms | iOS |
| Name | De 2 a 30 caracteres, único na loja |
| Primary Language | Portuguese (Brazil) |
| Bundle ID | O mesmo do Xcode |
| SKU | Código interno, como `meuritmo-001`. Não muda depois |
| User Access | Full Access |

**O Bundle ID não aparece?** Abra o projeto no Xcode com o Team certo em Signing & Capabilities, ou registre em [Identifiers](https://developer.apple.com/account/resources/identifiers/list).

**O nome já existe?** Acrescente algo que descreva: "Ritmo: hábitos diários". Não use marca de outra empresa.

## 2. Preencher os textos

| Campo | Limite | Boa prática |
|---|---|---|
| Subtitle | 30 caracteres | O benefício em uma frase |
| Promotional Text | 170 caracteres | Novidade do momento |
| Description | 4.000 caracteres | As duas primeiras linhas são as mais importantes |
| Keywords | 100 bytes | Separe por vírgula, **sem espaço**. Letras com acento ocupam 2 bytes |
| Support URL | Obrigatório | Página com contato real |
| Marketing URL | Opcional | Página do app |
| Copyright | Obrigatório | `2026 Seu Nome` |

| Não escreva | Motivo |
|---|---|
| Nome de concorrente nas palavras-chave | Regra 2.3.7 |
| "O melhor app do mundo" | Promessa que não dá para provar |
| "Também no Android" | Regra 2.3.10 |
| Preço no nome ou no subtítulo | Regra 2.3.7 |
| "Para crianças" | Expressão reservada à categoria Kids |

## 3. Capturas de tela

| Aparelho | Tamanho aceito | Obrigatória? |
|---|---|---|
| iPhone 6,9" | 1260 × 2736, 1290 × 2796 ou 1320 × 2868 | Sim. A de 6,5" é aceita no lugar |
| iPad 13" | 2064 × 2752 ou 2048 × 2732 | Só se o app roda no iPad |

- De 1 a 10 por tamanho, em PNG ou JPG, **sem transparência**.
- Mostre o app **em uso**. Só tela de abertura ou de login não serve (regra 2.3.3).
- Use dados fictícios, nunca de pessoas reais.
- A primeira captura é a mais vista: mostre o principal benefício.

No simulador: `⌘ S`. Para a barra de status ficar limpa:

```bash
xcrun simctl status_bar booted override --time 9:41 --batteryLevel 100 --batteryState charged
```

## 4. Privacidade, idade e preço

**App Privacy → Get Started.** Tudo fica no aparelho? Escolha *No, we do not collect data from this app*. Senão, marque cada tipo de dado e o uso. Clique em **Publish** no final: só salvar não basta.

**App Information → Age Ratings.** Responda com sinceridade. As faixas gerais são 4+, 9+, 13+, 16+ e 18+. No Brasil aparecem AL, A6, A10, A12, A14, A16 e A18.

**Pricing and Availability.** Escolha o preço e os países. Vai distribuir na União Europeia? Declare sua situação de **trader** em Business → Compliance. Quem é trader tem endereço, telefone e e-mail exibidos na loja europeia. Se não quiser vender lá agora, desmarque esses países.

### Regras específicas do Brasil

| Tema | O que saber |
|---|---|
| Idade | Apps **18+** só são baixados por adultos confirmados, [desde 24/02/2026](https://developer.apple.com/news/?id=f5zj08ey). A Apple faz essa barreira, mas a lei pode exigir mais de você |
| Verificação no app | Quando a lei exigir, use a [Declared Age Range API](https://developer.apple.com/br/support/age-assurance/). Importa muito em rede social, jogos e conteúdo adulto |
| Caixas de recompensa | Se o app declarar *loot boxes*, a classificação no Brasil vira 18+ |
| Comissões | A tabela [para o Brasil](https://developer.apple.com/support/app-distribution-in-brazil/) indica 21% padrão e 10% para o programa de pequenas empresas, mais 5% de processamento quando a compra é pela Apple. Confira antes de definir preços |

App com público infantil, saúde, dinheiro ou dados sensíveis? Procure orientação jurídica sobre LGPD e proteção de crianças. Este curso não substitui um advogado.

## 5. Enviar o build pelo Xcode

1. No topo, escolha **Any iOS Device (arm64)**. Com um simulador selecionado, o Archive fica apagado.
2. **Product → Archive**.
3. No **Organizer**, selecione o arquivo e clique em **Validate App**.
4. Corrija o que aparecer, aumente o **Build** e arquive de novo.
5. Clique em **Distribute App → App Store Connect → Upload**.
6. Espere o e-mail de processamento. Leia mesmo que o envio tenha dado certo: avisos de privacidade chegam por ali.

| Erro no envio | Solução |
|---|---|
| "No accounts" ou "No signing certificate" | Settings → Accounts, entre de novo e marque *Automatically manage signing* |
| "Bundle version must be higher" ou build repetido | Aumente o número de **Build** |
| Ícone com canal alfa | Exporte o PNG sem transparência |
| Falta uma "purpose string" | Acrescente a frase da permissão na aba Info |
| Motivo de API ausente | Complete o `PrivacyInfo.xcprivacy` |
| O build não aparece | Espere o processamento e veja seu e-mail |

Os textos exatos mudam entre versões do Xcode.

## 6. Testar com pessoas no TestFlight

| | Internos | Externos |
|---|---|---|
| Quem | Sua equipe no App Store Connect | Qualquer pessoa |
| Limite | 100 | 10.000 |
| Revisão | Não | Sim, no primeiro build |
| Validade | 90 dias por build | 90 dias por build |

1. Aba **TestFlight → Internal Testing → +**, crie um grupo e adicione o build.
2. Para externos, crie um grupo em **External Testing** e escreva *What to Test*.
3. Convide por e-mail ou crie um **link público**, com limite de pessoas.
4. Peça tarefas concretas: "crie um hábito e apague". Observe sem ajudar.

Não pague nem premie testadores: a regra 2.2 proíbe.

## 7. Enviar para revisão

1. Na página da versão, em **Build**, clique em **+** e escolha.
2. Preencha **App Review Information**: seu nome, telefone e e-mail.
3. Se há login, marque *Sign-in required* e informe usuário e senha.
4. Escreva as **Notes** (modelo abaixo).
5. Em **App Store Version Release**, escolha *Manually release this version*.
6. Clique em **Add for Review**.
7. Abra **Draft Submissions** e clique em **Submit for Review**.

> **Erro clássico:** parar no passo 6. *Add for Review* só coloca no carrinho. O envio acontece no passo 7.

### Modelo de notas para o revisor

```text
O QUE É: app para registrar hábitos diários.

COMO TESTAR:
1. Na aba Hoje, toque em + e crie um hábito.
2. Toque no hábito para marcar o dia.
3. Abra Progresso para ver o gráfico.

LOGIN: não é necessário.
(Se houver: usuário revisor@exemplo.com, senha ...)

PERMISSÕES: notificações, só se o lembrete for ligado em Ajustes.

COMPRAS: não há.

DADOS: tudo fica no aparelho. Nada é enviado a servidores.
```

Escreva também em inglês: facilita o trabalho de quem revisa.

## 8. Entender o status

![Do envio até a loja](imagens/status.svg)

| Status | Significa | O que fazer |
|---|---|---|
| Prepare for Submission | Falta completar | Preencha |
| Waiting for Review | Na fila | Espere |
| In Review | Alguém está avaliando | Não desligue o servidor |
| Pending Developer Release | **Aprovado** | Clique em *Release This Version* |
| Ready for Distribution | Na loja, em até 24 h | Comemore |
| Metadata Rejected | Problema nos textos ou imagens | Corrija e responda. Pode não precisar de build novo |
| Rejected | Problema no app | Veja a [parte 5](5-recusas-e-bloqueios.md) |
| Invalid Binary | O build não atende aos requisitos | Envie outro |
| Developer Rejected | Você cancelou | Envie quando quiser |

Achou um erro com o app na fila? Você pode retirar a versão e enviar outra. Ela volta para a fila.
