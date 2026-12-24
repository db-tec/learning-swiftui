# Parte 4: As regras da Apple

As [diretrizes oficiais](https://developer.apple.com/app-store/review/guidelines/) têm cinco capítulos. Aqui está o que mais afeta quem publica sozinho, em linguagem simples. O número ajuda a achar o texto original e aparece na mensagem de recusa.

![Os cinco capítulos: segurança, desempenho, negócios, design e legal](imagens/capitulos.svg)

## 1. Segurança

| Regra | Exige |
|---|---|
| 1.1 Conteúdo | Nada de ódio, violência gratuita, pornografia, informação falsa ou trotes. "É só brincadeira" não justifica |
| 1.2 Conteúdo de usuários | As **quatro** ferramentas abaixo |
| 1.3 Categoria Kids | Sem links externos ou compras fora de uma barreira para os pais. Em geral, sem anúncios e estatísticas de terceiros |
| 1.4 Saúde e risco | App médico passa por análise mais rigorosa. É proibido dizer que mede pressão, glicose, temperatura ou oxigênio só com os sensores do iPhone |
| 1.5 Contato | Um jeito fácil de falar com você, no app e no site |
| 1.6 Dados | Proteger as informações das pessoas |

**Seu app tem comentários, fotos ou chat?** Ele precisa de:

- [ ] Filtro para conteúdo ofensivo.
- [ ] Botão de **denunciar**, com resposta rápida sua.
- [ ] Opção de **bloquear** outra pessoa.
- [ ] Contato publicado.

Faltar uma delas é motivo de recusa. Para um primeiro app, evite conteúdo público de usuários.

## 2. Desempenho

| Regra | Exige |
|---|---|
| 2.1 App completo | Versão final, sem falhas, sem texto provisório, sem site vazio, com conta de teste e servidor ligado |
| 2.2 Testes | "Beta" e "demonstração" vão para o TestFlight, não para a loja |
| 2.3 Informações corretas | Descrição, capturas e classificação verdadeiras |
| 2.3.1 | **Nada escondido.** Explique funções novas de forma específica nas notas |
| 2.4.2 | Não gastar bateria à toa nem minerar criptomoeda |
| 2.5.1 | Só APIs públicas da Apple |
| 2.5.2 | Não baixar código que mude as funções do app depois da revisão |
| 2.5.4 | Rodar em segundo plano só para o fim previsto |
| 2.5.5 | Funcionar em redes só IPv6. Use `URLSession` com nomes, não com números de IP |
| 2.5.14 | Consentimento e aviso visível ao gravar |

## 3. Negócios

### O que usa a compra da Apple?

| Você vende... | Como cobrar |
|---|---|
| Função extra, moedas de jogo, conteúdo, versão premium | **Compra dentro do app** (3.1.1), ou as alternativas permitidas no país |
| Camiseta, comida, corrida, ingresso para evento presencial | Cartão ou Apple Pay (3.1.3(e)) |
| Aula particular ao vivo, entre duas pessoas | Outros meios são permitidos (3.1.3(d)) |

No Brasil, desde o iOS 26.5, há [opções de pagamento alternativo](https://developer.apple.com/support/payment-options-on-the-app-store-in-brazil/). Elas exigem autorização própria, avisos na tela, relatórios mensais e comissão. Para começar, a compra da Apple é o caminho mais simples.

- [ ] Botão **Restaurar compras**.
- [ ] Preço, período e renovação visíveis **antes** de assinar.
- [ ] Assinatura de pelo menos 7 dias, com valor contínuo.
- [ ] Links para termos de uso e privacidade perto da assinatura.
- [ ] Chances mostradas antes de comprar uma caixa de recompensa.

**Proibido:** liberar função por código ou chave de licença própria, obrigar a pessoa a avaliar o app e cobrar valores absurdos.

## 4. Design

| Regra | Exige |
|---|---|
| 4.1 Cópias | Ideia, nome e ícone próprios |
| 4.2 Função mínima | Mais do que um site dentro de uma moldura. Lista de links ou propaganda não basta |
| 4.2.6 Modelos prontos | App gerado por serviço de modelos deve ser enviado pelo dono do conteúdo |
| 4.3 Repetidos | Não enviar o mesmo app várias vezes. Lanterna, timer simples, papel de parede e horóscopo precisam oferecer algo bem diferente |
| 4.5.4 Notificações | O app funciona sem elas. Propaganda só com autorização e opção de desligar |
| 4.8 Login | Se só há login social, ofereça uma opção equivalente que preserve a privacidade |

> **Aplicado a este curso:** o app de hábitos do módulo 18 é um tema muito comum. Enviado sem mudanças, pode cair em 4.1 ou 4.3. Crie um diferencial: um público específico, uma mecânica nova, um visual seu.

## 5. Legal e privacidade

| Regra | Exige |
|---|---|
| 5.1.1(i) | Política de privacidade na loja **e dentro do app** |
| 5.1.1(ii) | Consentimento, frase clara e um jeito de voltar atrás |
| 5.1.1(iii) | Pedir só os dados necessários |
| 5.1.1(v) | Não obrigar login sem motivo. Apagar a conta por dentro do app |
| 5.1.2 | Permissão antes de compartilhar dados, **inclusive com IA de terceiros** |
| 5.1.3 Saúde | Nunca usar dados de saúde para anúncios, nem guardá-los no iCloud |
| 5.1.4 Crianças | Cumprir as leis de proteção. Evitar anúncios e estatísticas de terceiros |
| 5.2 Direitos | Só usar música, imagem, marca e texto seus ou licenciados |
| 5.3 Apostas | Licença e bloqueio por região. Não é projeto para iniciante |
| 5.6 Conduta | Respeito nas respostas. Nada de avaliações falsas |

## Que cuidado o meu app pede?

| Tipo de app | Atenção extra | Dificuldade |
|---|---|---|
| Ferramenta sem login, dados no aparelho | 2.1, 4.2, 4.3 | Baixa |
| Com login e servidor | 2.1, 5.1.1(v), 4.8 | Média |
| Com assinatura | 3.1.1, 3.1.2 | Média |
| Com IA | 5.1.2, 1.1, 2.3 | Média |
| Rede social ou chat | 1.2, 5.1, idade | Alta |
| Infantil | 1.3, 5.1.4 | Alta |
| Saúde | 1.4.1, 5.1.3 | Alta |
| Finanças, VPN, criptomoeda, apostas | Licenças e conta de organização, conforme o caso | Muito alta |

**Para o primeiro app, escolha a primeira linha.**
