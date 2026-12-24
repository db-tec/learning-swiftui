#!/usr/bin/env python3
"""Desenha os diagramas (SVG) usados nas aulas."""
from html import escape
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
AZUL, VERDE, LARANJA, ROXO, ROSA, CINZA = "#1f6feb", "#1a7f4e", "#c2570c", "#7048c6", "#c2356b", "#57606a"
CORES = [AZUL, VERDE, LARANJA, ROXO, ROSA, CINZA]


class Desenho:
    def __init__(self, w, h):
        self.w, self.h, self.o = w, h, []

    def caixa(self, x, y, w, h, titulo="", texto="", cor=AZUL, cheio=False, tracejado=False):
        fundo = cor if cheio else "#ffffff"
        self.o.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="12" fill="{fundo}" stroke="{cor}" stroke-width="2.5"{" stroke-dasharray=\"8 6\"" if tracejado else ""}/>')
        linhas = [(l, True) for l in titulo.split("\n") if l] + [(l, False) for l in texto.split("\n") if l]
        y0 = y + h / 2 - (len(linhas) - 1) * 11
        for i, (l, forte) in enumerate(linhas):
            self.txt(x + w / 2, y0 + i * 22, l, 17 if forte else 14, "#ffffff" if cheio else (cor if forte else "#24292f"), forte)

    def txt(self, x, y, t, tam=15, cor="#24292f", forte=False, ancora="middle"):
        self.o.append(f'<text x="{x}" y="{y + tam * .35:.1f}" font-size="{tam}" fill="{cor}" text-anchor="{ancora}" font-weight="{700 if forte else 400}">{escape(t)}</text>')

    def seta(self, x1, y1, x2, y2, rotulo="", dy=-14):
        self.o.append(f'<path d="M{x1} {y1}L{x2} {y2}" stroke="#57606a" stroke-width="2.5" marker-end="url(#s)"/>')
        if rotulo:
            self.txt((x1 + x2) / 2, (y1 + y2) / 2 + dy, rotulo, 13, "#57606a")

    def salvar(self, caminho):
        p = RAIZ / caminho
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {self.w} {self.h}" width="{self.w}" height="{self.h}" font-family="-apple-system, Helvetica, Arial, sans-serif">'
                     '<defs><marker id="s" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L10 5L0 10z" fill="#57606a"/></marker></defs>'
                     f'<rect width="{self.w}" height="{self.h}" rx="16" fill="#f6f8fa"/>' + "".join(self.o) + "</svg>\n")


def fluxo(caminho, itens, rotulos=None, larg=170, vao=44):
    """Caixas da esquerda para a direita, ligadas por setas."""
    n = len(itens)
    d = Desenho(40 + n * larg + (n - 1) * vao, 150)
    for i, (t, x) in enumerate(itens):
        px = 20 + i * (larg + vao)
        d.caixa(px, 35, larg, 80, t, x, CORES[i % 6])
        if i < n - 1:
            d.seta(px + larg + 3, 75, px + larg + vao - 4, 75, (rotulos or [""] * n)[i])
    d.salvar(caminho)


def ciclo(caminho, itens):
    """Quatro caixas em círculo."""
    d = Desenho(720, 300)
    pos = [(40, 30), (470, 30), (470, 190), (40, 190)]
    for i, ((x, y), (t, s)) in enumerate(zip(pos, itens)):
        d.caixa(x, y, 210, 80, t, s, CORES[i])
    d.seta(254, 70, 466, 70)
    d.seta(575, 114, 575, 186)
    d.seta(466, 230, 254, 230)
    d.seta(145, 186, 145, 114)
    d.salvar(caminho)


I, M, A, P = "1-iniciante", "2-intermediario", "3-avancado", "4-publicacao"
F = "5-projeto-final/modulo-18-meu-ritmo"

fluxo("ferramentas/imagens/trilha.svg", [("1. Iniciante", "Swift e telas"), ("2. Intermediário", "Estado e dados"), ("3. Avançado", "Internet e testes"), ("4. Publicação", "Site e App Store"), ("5. Projeto final", "Seu app no mundo")])
fluxo("ferramentas/imagens/metodo.svg", [("Ler", "pouco por vez"), ("Digitar", "sem copiar"), ("Mudar", "prever e testar"), ("Criar", "o exercício"), ("Lembrar", "1 dia, 1 semana,\n1 mês")], larg=150)

d = Desenho(900, 400)
d.caixa(20, 20, 860, 44, "Barra superior: executar (▶), parar (■) e escolher o aparelho", cor=CINZA)
d.caixa(20, 76, 180, 240, "Navegador", "arquivos\ndo projeto", AZUL)
d.caixa(212, 76, 270, 240, "Editor", "onde você escreve\no código", VERDE)
d.caixa(494, 76, 190, 240, "Preview", "a tela desenhada\nao lado", LARANJA)
d.caixa(696, 76, 184, 240, "Inspetor", "propriedades do\nitem selecionado", ROXO)
d.caixa(20, 328, 860, 52, "Console: mensagens do print() e erros", cor=CINZA)
d.salvar(f"{I}/modulo-01-preparando-o-mac/imagens/xcode.svg")

d = Desenho(700, 200)
d.caixa(60, 30, 250, 100, "let nome", '"Ana"', AZUL, )
d.caixa(390, 30, 250, 100, "var idade", "29 → 30", VERDE, tracejado=True)
d.txt(185, 160, "Caixa trancada: não muda", 16)
d.txt(515, 160, "Caixa aberta: pode mudar", 16)
d.salvar(f"{I}/modulo-02-swift-basico/imagens/caixas.svg")

d = Desenho(700, 200)
d.caixa(60, 30, 250, 100, "String?", '"Bia"', VERDE)
d.caixa(390, 30, 250, 100, "String?", "nil", CINZA, tracejado=True)
d.txt(185, 160, "Há um valor dentro", 16)
d.txt(515, 160, "A caixa está vazia", 16)
d.salvar(f"{I}/modulo-02-swift-basico/imagens/opcional.svg")

d = Desenho(760, 270)
d.txt(190, 28, "struct: cópia", 18, AZUL, True)
d.caixa(30, 60, 140, 60, "a", "x = 0", AZUL)
d.caixa(210, 60, 140, 60, "b", "x = 10", AZUL)
d.txt(190, 160, "Dois valores separados", 15)
d.txt(570, 28, "class: compartilha", 18, LARANJA, True)
d.caixa(420, 60, 100, 50, "c", cor=LARANJA)
d.caixa(620, 60, 100, 50, "d", cor=LARANJA)
d.caixa(490, 170, 160, 60, "objeto", "x = 10", LARANJA)
d.seta(480, 113, 540, 166)
d.seta(660, 113, 600, 166)
d.txt(570, 250, "Um objeto só", 15)
d.salvar(f"{I}/modulo-03-swift-modelos/imagens/struct-class.svg")

d = Desenho(760, 220)
d.o.append('<rect x="70" y="30" width="250" height="110" fill="#ffd84d"/>')
d.txt(195, 85, "Texto", 24, forte=True)
d.txt(195, 175, ".padding().background()", 16, AZUL, True)
d.txt(195, 200, "A cor cobre o espaço")
d.o.append('<rect x="440" y="30" width="250" height="110" fill="none" stroke="#57606a" stroke-dasharray="6 5"/><rect x="525" y="66" width="80" height="38" fill="#ffd84d"/>')
d.txt(565, 85, "Texto", 24, forte=True)
d.txt(565, 175, ".background().padding()", 16, LARANJA, True)
d.txt(565, 200, "O espaço fica sem cor")
d.salvar(f"{I}/modulo-04-primeiras-telas/imagens/ordem.svg")

d = Desenho(780, 270)
for i, c in enumerate([AZUL, VERDE, LARANJA]):
    d.caixa(80, 30 + i * 60, 110, 48, str(i + 1), cor=c, cheio=True)
    d.caixa(275 + i * 80, 85, 66, 66, str(i + 1), cor=c, cheio=True)
    d.caixa(580 + i * 32, 45 + i * 36, 90, 90, str(i + 1), cor=c, cheio=True)
for x, t, s in ((135, "VStack", "de cima para baixo"), (388, "HStack", "lado a lado"), (657, "ZStack", "em camadas")):
    d.txt(x, 228, t, 18, forte=True)
    d.txt(x, 250, s, 14)
d.salvar(f"{I}/modulo-05-layout/imagens/pilhas.svg")
fluxo(f"{I}/modulo-05-layout/imagens/layout.svg", [("1. O pai oferece", '"Você tem 300 pontos"'), ("2. O filho escolhe", '"Uso só 120"'), ("3. O pai posiciona", '"Fique no centro"')], larg=220)

ciclo(f"{M}/modulo-06-estado/imagens/ciclo.svg", [("1. Toque", "a pessoa usa o app"), ("2. O estado muda", "total += 1"), ("3. O body roda", "com o valor novo"), ("4. A tela atualiza", "sozinha")])
d = Desenho(720, 290)
d.caixa(210, 25, 300, 80, "LampadaView (pai)", "@State acesa: o valor mora aqui", AZUL)
d.caixa(210, 185, 300, 80, "Interruptor (filho)", "@Binding ligado: só empresta", VERDE)
d.seta(290, 108, 290, 181)
d.seta(430, 181, 430, 108)
d.txt(275, 145, "envia $acesa", 14, ancora="end")
d.txt(445, 145, "altera o valor", 14, ancora="start")
d.salvar(f"{M}/modulo-06-estado/imagens/binding.svg")

d = Desenho(860, 250)
for i, (t, s) in enumerate([("NavigationStack", "entrar e voltar"), ("TabView", "áreas principais"), ("sheet", "tarefa curta")]):
    x = 30 + i * 280
    d.o.append(f'<rect x="{x}" y="20" width="240" height="160" rx="12" fill="#fff" stroke="{CORES[i]}" stroke-width="2.5"/>')
    d.txt(x + 120, 208, t, 17, CORES[i], True)
    d.txt(x + 120, 230, s, 14)
d.caixa(45, 60, 90, 80, "Lista", cor=AZUL)
d.caixa(165, 60, 90, 80, "Detalhe", cor=AZUL)
d.seta(137, 100, 162, 100)
for i, t in enumerate(["Início", "Pedidos", "Perfil"]):
    d.caixa(320 + i * 73, 138, 68, 34, "", t, VERDE)
d.txt(430, 80, "Conteúdo da aba", 14)
d.caixa(605, 85, 210, 95, "Nova nota", "Cancelar   Salvar", LARANJA)
d.salvar(f"{M}/modulo-08-navegacao/imagens/navegacao.svg")

d = Desenho(800, 210)
for i, (t, s) in enumerate([("View", "mostra a tela"), ("Store", "estado e regras"), ("Modelo", "os dados")]):
    d.caixa(20 + i * 285, 60, 190, 90, t, s, CORES[i])
d.seta(214, 85, 301, 85, "ação")
d.seta(301, 125, 214, 125, "mudança", 18)
d.seta(499, 105, 586, 105, "usa")
d.salvar(f"{M}/modulo-09-observable-e-arquitetura/imagens/arquitetura.svg")
fluxo(f"{M}/modulo-10-persistencia/imagens/swiftdata.svg", [("@Model", "define os dados"), ("ModelContainer", "guarda no aparelho"), ("@Query", "lê e observa"), ("Tela", "sempre atual")])

fluxo(f"{A}/modulo-11-rede/imagens/rede.svg", [("App", "faz o pedido"), ("Servidor", "responde JSON"), ("JSONDecoder", "converte em struct"), ("Tela", "mostra o resultado")])
d = Desenho(800, 230)
d.caixa(20, 75, 170, 70, "Parado", "nada pedido", CINZA)
d.caixa(290, 75, 190, 70, "Carregando", "mostre progresso", AZUL)
d.caixa(590, 20, 190, 70, "Sucesso", "mostre os dados", VERDE)
d.caixa(590, 135, 190, 70, "Falha", "explique e ofereça\ntentar de novo", ROSA)
d.seta(194, 110, 286, 110, "buscar")
d.seta(484, 98, 586, 60)
d.seta(484, 122, 586, 165)
d.salvar(f"{A}/modulo-11-rede/imagens/estados.svg")
fluxo(f"{A}/modulo-14-testes-e-depuracao/imagens/teste.svg", [("1. Preparar", "criar os dados"), ("2. Executar", "chamar a função"), ("3. Conferir", "#expect(...)")], larg=200)

d = Desenho(860, 200)
for i, (t, s) in enumerate([("Site", "HTML e CSS\ndivulga o app"), ("Servidor", "Swift com Vapor\nguarda e envia dados"), ("WebAssembly", "regras em Swift\nrodando no navegador")]):
    d.caixa(20 + i * 280, 60, 260, 110, t, s, CORES[i])
d.txt(430, 32, "Três formas de levar seu projeto para a web", 18, forte=True)
d.salvar(f"{P}/modulo-15-site-do-app/imagens/web.svg")
fluxo(f"{P}/modulo-16-swift-no-servidor/imagens/servidor.svg", [("iPhone", "app em SwiftUI"), ("API", "Swift com Vapor"), ("Banco de dados", "guarda tudo")], ["HTTPS", ""], larg=200, vao=80)
et = [("1. Conta", "Developer Program"), ("2. Preparar", "projeto e site"), ("3. Cadastrar", "App Store Connect"), ("4. Archive", "enviar o build"), ("5. TestFlight", "pessoas testam"), ("6. Revisão", "a Apple avalia"), ("7. Loja", "no ar!")]
d = Desenho(880, 270)
for i, (t, s) in enumerate(et):
    x, y = (20 + i * 215, 30) if i < 4 else (665 - (i - 4) * 215, 165)
    d.caixa(x, y, 180, 76, t, s, CORES[i % 6])
    if i < 3:
        d.seta(x + 183, y + 38, x + 211, y + 38)
    elif i == 3:
        d.seta(x + 90, y + 79, x + 90, y + 131)
    elif i < 6:
        d.seta(x - 3, y + 38, x - 31, y + 38)
d.salvar(f"{P}/modulo-17-app-store/imagens/publicacao.svg")

d = Desenho(760, 300)
d.caixa(290, 20, 180, 56, "Meu Ritmo", cor=CINZA)
for i, (t, s) in enumerate([("Hoje", "marcar hábitos"), ("Progresso", "gráfico e sequência"), ("Ajustes", "lembrete e sobre")]):
    d.caixa(20 + i * 260, 120, 200, 66, t, s, CORES[i])
    d.seta(380, 78, 120 + i * 260, 116)
d.caixa(20, 225, 200, 56, "Editor", "criar e editar", ROXO)
d.seta(120, 189, 120, 221)
d.salvar(f"{F}/imagens/mapa.svg")
fluxo(f"{F}/imagens/jornada.svg", [("Ideia", "um problema"), ("Código", "telas e testes"), ("Site", "privacidade"), ("TestFlight", "pessoas reais"), ("App Store", "lançamento")], larg=150)

d = Desenho(860, 190)
for i, (t, s) in enumerate([("Ordem", "um passo\ndepois do outro"), ("Memória", "guardar\npara usar depois"), ("Escolha", "se... senão..."), ("Repetição", "fazer de novo\nsem cansar")]):
    d.caixa(20 + i * 210, 35, 190, 120, t, s, CORES[i])
d.salvar(f"{I}/modulo-00-o-que-e-programar/imagens/superpoderes.svg")

Q = f"{P}/modulo-17-app-store/imagens"
d = Desenho(820, 250)
for i, (t, x) in enumerate([("Política", "no site e no app"), ("Formulário", "App Store Connect"), ("Manifesto", "PrivacyInfo.xcprivacy")]):
    d.caixa(20 + i * 270, 25, 240, 80, t, x, CORES[i])
    d.seta(140 + i * 270, 108, 410 + (i - 1) * 90, 166)
d.caixa(250, 170, 320, 60, "Os três contam a mesma história", cor=CINZA, cheio=True)
d.salvar(f"{Q}/privacidade.svg")

d = Desenho(900, 270)
for i, (t, x) in enumerate([("Na fila", "Waiting for Review"), ("Em revisão", "In Review"), ("Aprovado", "Pending Developer\nRelease"), ("Na loja", "Ready for\nDistribution")]):
    d.caixa(20 + i * 222, 30, 192, 86, t, x, [CINZA, AZUL, VERDE, VERDE][i])
    if i < 3:
        d.seta(215 + i * 222, 73, 238 + i * 222, 73)
d.caixa(242, 175, 192, 76, "Recusado", "corrigir e responder", ROSA)
d.seta(338, 119, 338, 171)
d.seta(239, 213, 116, 121, "reenviar", 14)
d.salvar(f"{Q}/status.svg")

d = Desenho(900, 170)
for i, (t, x) in enumerate([("1. Segurança", "proteger\nas pessoas"), ("2. Desempenho", "funcionar\nde verdade"), ("3. Negócios", "cobrar do\njeito certo"), ("4. Design", "ser útil\ne original"), ("5. Legal", "respeitar leis\ne privacidade")]):
    d.caixa(15 + i * 176, 25, 164, 120, t, x, CORES[i])
d.salvar(f"{Q}/capitulos.svg")
