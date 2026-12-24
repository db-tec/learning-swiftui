# Módulo 15: O site do seu app

**Nível:** publicação · **Tempo sugerido:** 3 a 4 horas · **Pré-requisito:** nenhum

## Dá para publicar um app SwiftUI na web?

**Não diretamente.** O SwiftUI cria apps para aparelhos da Apple e não gera sites. "Publicar na web" pode ser três coisas:

![Site, servidor e WebAssembly](imagens/web.svg)

| Objetivo | Caminho | Módulo |
|---|---|---|
| Divulgar o app | Site simples em HTML | **Este** |
| Guardar dados em um servidor | API em Swift com Vapor | 16 |
| Rodar código Swift no navegador | WebAssembly | 16 |

## Por que você precisa de um site

A App Store pede o endereço público de uma **política de privacidade** e de uma página de **suporte**. O primeiro é [obrigatório](https://developer.apple.com/app-store/app-privacy-details/). Faça o site **antes** de enviar o app.

O site do projeto final está pronto em `5-projeto-final/modulo-18-meu-ritmo/site/`:

![Página inicial do site no computador](imagens/site.png)

| Arquivo | Conteúdo |
|---|---|
| `index.html` | Apresentação do app |
| `privacidade.html` | Política de privacidade |
| `suporte.html` | Ajuda e contato |
| `estilo.css` | Cores e tamanhos |

## HTML em dois minutos

HTML é feito de etiquetas que abrem e fecham. Compare com o que você já sabe:

| HTML | SwiftUI |
|---|---|
| `<h1>Título</h1>` | `Text("Título").font(.largeTitle)` |
| `<p>Texto</p>` | `Text("Texto")` |
| `<img src="foto.png">` | `Image("foto")` |
| `<a href="...">Abrir</a>` | `Link("Abrir", destination: ...)` |

<!-- codigo: ../../5-projeto-final/modulo-18-meu-ritmo/site/index.html -->
**Arquivo:** [`5-projeto-final/modulo-18-meu-ritmo/site/index.html`](../../5-projeto-final/modulo-18-meu-ritmo/site/index.html)

```html
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Meu Ritmo: hábitos simples</title>
  <meta name="description" content="Crie hábitos, marque o dia e acompanhe sua sequência.">
  <link rel="stylesheet" href="estilo.css">
</head>
<body>
  <header><strong>Meu Ritmo</strong><nav><a href="index.html">Início</a> · <a href="suporte.html">Ajuda</a></nav></header>
  <main>
    <section class="capa">
      <div>
        <h1>Um hábito pequeno por dia.</h1>
        <p>Crie seus hábitos, marque o que fez hoje e veja sua sequência crescer. Sem conta e sem anúncios.</p>
        <!-- TROQUE o # pelo link do app depois da aprovação na App Store -->
        <a class="botao" href="#">Em breve na App Store</a>
      </div>
      <img src="captura.png" alt="Tela Hoje do app, com quatro hábitos na lista">
    </section>
  </main>
  <footer><a href="privacidade.html">Política de privacidade</a></footer>
</body>
</html>
```
<!-- fim -->

#### 🔍 Entenda cada parte

**💡 Imagine assim:** O HTML é o esqueleto da página. O CSS, no outro arquivo, é a roupa.

| Código | O que faz |
|---|---|
| `<!doctype html>` | Avisa que o arquivo é uma página web. |
| `<html lang="pt-BR">` | Diz que o idioma é português do Brasil. |
| `<head>` | Informações para o navegador, que não aparecem na página. |
| `<title>` | O nome que aparece na aba. |
| `<link rel="stylesheet">` | Veste a página com o `estilo.css`. |
| `<body>` | Tudo que aparece. |
| `<main>, <header>, <footer>` | O meio, o topo e o rodapé. |
| `alt="..."` | Descreve a imagem para quem não pode vê-la. |
| `<!-- -->` | Um bilhete para pessoas, como o `//` do Swift. |

**👣 O que acontece, em ordem:**

1. O navegador lê de cima para baixo.
2. Carrega o estilo.
3. Desenha topo, meio e rodapé.

**🧪 Experimente:** Mude o texto do `<h1>`, salve e recarregue a página.

Para ver no computador, dentro da pasta `site`:

```bash
python3 -m http.server 8000
```

Abra `http://localhost:8000`. Para parar, use `Ctrl C`.

## Publicar com o GitHub Pages

1. Crie uma conta no [GitHub](https://github.com) e um repositório **público** chamado `meu-ritmo`.
2. No repositório, clique em **Add file → Upload files**, arraste **o conteúdo** da pasta `site` (não a pasta) e clique em **Commit changes**. O `index.html` deve ficar na raiz.
3. Abra **Settings → Pages**.
4. Em **Source**, escolha **Deploy from a branch**, depois `main` e `/ (root)`. Salve.
5. Espere [até 10 minutos](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site).

O endereço será `https://SEU-USUARIO.github.io/meu-ritmo/`.

> **Atenção:** tudo que estiver nesse repositório fica público. Não envie senhas nem dados pessoais.

## Conferência

- [ ] As três páginas abrem no celular, fora da sua rede.
- [ ] Você trocou `[DATA]`, `[SEU NOME]` e `[SEU E-MAIL]`.
- [ ] A política descreve o que o app **realmente** faz.
- [ ] O link abre com `https`.

O texto de privacidade é um ponto de partida, não orientação jurídica. Se o app coletar dados, procure ajuda especializada sobre a LGPD.
