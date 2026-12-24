#!/usr/bin/env python3
"""Atualiza os trechos de código das aulas e gera os PDFs.

Uso:  python3 ferramentas/gerar.py          atualiza os .md e cria os PDFs
      python3 ferramentas/gerar.py --md     atualiza só os .md
"""
import html
import os
import re
import signal
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
MODULOS = sorted(RAIZ.glob("[1-5]-*/modulo-*/README.md"), key=lambda p: p.parent.name)
NIVEIS = {"1": "Iniciante", "2": "Intermediário", "3": "Avançado", "4": "Publicação", "5": "Projeto final"}
LINGUA = {".swift": "swift", ".html": "html", ".xcprivacy": "xml"}


def bloco(marca, conteudo):
    return f"<!-- {marca} -->\n{conteudo.strip()}\n<!-- fim -->"


def preencher(readme):
    """Troca o conteúdo entre <!-- marca --> e <!-- fim --> pelo arquivo real."""
    pasta = readme.parent
    cache = RAIZ / "ferramentas/saidas"

    def troca(m):
        marca, tipo, valor = m[1], m[2], (m[3] or "").strip()
        if tipo == "codigo":
            arq = pasta / valor
            txt = re.sub(r"^// (exemplo|captura): .*\n", "", arq.read_text(), flags=re.M).strip()
            nome = arq.resolve().relative_to(pasta.resolve()) if arq.resolve().is_relative_to(pasta.resolve()) else arq.resolve().relative_to(RAIZ)
            ling = LINGUA.get(arq.suffix, "dockerfile" if arq.name == "Dockerfile" else "text")
            return bloco(marca, f"**Arquivo:** [`{nome}`]({valor})\n\n```{ling}\n{txt}\n```")
        if tipo == "saida":
            saida = cache / f"{pasta.name}-{Path(valor).stem}.txt"
            return bloco(marca, f"**O que aparece ao executar:**\n\n```text\n{saida.read_text().strip()}\n```")
        if tipo == "telas":
            imgs = [v.strip() for v in valor.split(",")]
            for v in imgs:
                assert (pasta / f"imagens/{v}.png").exists(), f"falta a imagem {v} em {pasta.name}"
            tags = "\n".join(f'  <img src="imagens/{v}.png" alt="Tela do exemplo {v} no iPhone" width="230">' for v in imgs)
            return bloco(marca, f'<p align="center" class="telas">\n{tags}\n</p>')
        if tipo == "solucao":
            links, telas = [], []
            for v in (x.strip() for x in valor.split(",")):
                arq = v if v.endswith(".swift") else f"{v}.swift"
                assert (pasta / "solucoes" / arq).exists(), arq
                links.append(f"[`solucoes/{arq}`](solucoes/{arq})")
                if (pasta / f"imagens/{v}.png").exists():
                    telas.append(f'  <img src="imagens/{v}.png" alt="Resultado esperado do exercício" width="230">')
            corpo = "**Solução (tente antes de abrir):** " + ", ".join(links)
            if telas:
                corpo = "**Resultado esperado:**\n\n" + '<p align="center" class="telas">\n' + "\n".join(telas) + "\n</p>\n\n" + corpo
            return bloco(marca, corpo)
        if tipo == "api":
            return bloco(marca, "Resposta:\n\n```json\n" + (cache / "api.txt").read_text().strip() + "\n```")
        return m[0]

    txt = readme.read_text()
    txt = re.sub(r"<!-- ((codigo|saida|telas|solucao|api)(?:: ([^>]*?))?) -->(?:\n(?:(?!<!-- (?:codigo|saida|telas|solucao|api|respostas)).)*?<!-- fim -->)?", troca, txt, flags=re.S)
    if "<!-- respostas -->" in txt:
        txt = txt.replace("<!-- respostas -->", "### Respostas")
    readme.write_text(txt)


CSS = """
@page { size: A4; margin: 17mm 16mm 18mm; @bottom-center { content: counter(page); font: 9pt Helvetica; color: #57606a; } }
@page capa { margin: 0; @bottom-center { content: ""; } }
* { box-sizing: border-box; -webkit-print-color-adjust: exact; }
body { font: 10.5pt/1.55 -apple-system, "Helvetica Neue", Arial, sans-serif; color: #1f2328; margin: 0; }
h1 { font-size: 23pt; line-height: 1.15; margin: 0 0 10pt; color: #b93815; }
h2 { font-size: 15pt; margin: 20pt 0 6pt; } h3 { font-size: 12pt; margin: 14pt 0 4pt; }
h4 { font-size: 11pt; margin: 12pt 0 4pt; } h1, h2, h3, h4 { break-after: avoid; }
p, li { orphans: 3; widows: 3; } a { color: #0b57d0; text-decoration: none; }
code { font: 9pt Menlo, monospace; background: #eff1f3; padding: 1pt 3pt; border-radius: 3pt; }
pre { font: 8.2pt/1.45 Menlo, monospace; background: #f6f8fa; border: .6pt solid #d1d9e0; border-radius: 6pt; padding: 8pt 10pt; white-space: pre-wrap; overflow-wrap: anywhere; }
pre code { font: inherit; background: none; padding: 0; }
table { border-collapse: collapse; width: 100%; margin: 8pt 0; font-size: 9.5pt; }
th, td { border: .6pt solid #d1d9e0; padding: 4pt 7pt; text-align: left; vertical-align: top; } th { background: #f6f8fa; }
tr { break-inside: avoid; }
blockquote { margin: 9pt 0; padding: 5pt 11pt; background: #fff4ec; border-left: 3pt solid #e8590c; break-inside: avoid; } blockquote p { margin: 3pt 0; }
img { max-width: 100%; max-height: 225mm; } p > img:only-child { display: block; margin: 8pt auto; }
.telas { text-align: center; break-inside: avoid; } .telas img { width: 43mm; border-radius: 5mm; border: .8pt solid #b8bfc7; margin: 2mm 3mm; }
li.tarefa { list-style: none; margin-left: -12pt; }
.modulo { break-before: page; } .modulo:first-child { break-before: auto; }
.capa { page: capa; height: 296mm; padding: 85mm 25mm 0; background: linear-gradient(150deg, #f05138, #b93815); color: #fff; }
.capa h1 { color: #fff; font-size: 40pt; } .capa p { font-size: 15pt; }
.sumario li { margin: 4pt 0; }
"""


def para_html(md_path, ancora=""):
    import markdown
    txt = md_path.read_text()
    txt = re.sub(r"<!--.*?-->\n?", lambda m: "" if re.match(r"<!-- (codigo|saida|telas|solucao|api|fim)", m[0]) else m[0], txt, flags=re.S)
    txt = re.sub(r"^- \[ \] ", "- ☐ ", txt, flags=re.M)
    corpo = markdown.markdown(txt, extensions=["tables", "fenced_code", "codehilite", "sane_lists", "md_in_html"],
                              extension_configs={"codehilite": {"guess_lang": False, "noclasses": True, "pygments_style": "xcode"}})
    corpo = re.sub(r'(<img [^>]*?)src="(?!https?:)([^"]+)"', lambda m: f'{m[1]}src="{(md_path.parent / m[2]).resolve().as_uri()}"', corpo)
    corpo = corpo.replace("<li>☐", '<li class="tarefa">☐')

    def link(m):  # link local não funciona em PDF: vira âncora ou texto
        alvo = m[1]
        if re.match(r"https?:|mailto:", alvo):
            return m[0]
        mod = re.search(r"modulo-(\d\d)[^/]*/README\.md$", alvo)
        if ancora and mod:
            return f'<a href="#m{mod[1]}">{m[2]}</a>'
        if ancora and re.match(r"\d-[\w-]+\.md$", alvo):
            return f'<a href="#p{alvo[0]}">{m[2]}</a>'
        if ancora and alvo in ("GLOSSARIO.md", "DICIONARIO.md"):
            return f'<a href="#{alvo[:-3].lower()}">{m[2]}</a>'
        return m[2]
    corpo = re.sub(r'<a href="([^"]+)">(.*?)</a>', lambda m: link(m) if "&lt;" not in m[1] else m[0], corpo, flags=re.S)
    return f'<section class="modulo" id="{ancora}">{corpo}</section>'


def solucoes_html(pasta):
    from pygments import highlight
    from pygments.formatters import HtmlFormatter
    from pygments.lexers import SwiftLexer
    arqs = sorted((pasta / "solucoes").glob("*.swift")) if (pasta / "solucoes").exists() else []
    if not arqs:
        return ""
    s = '<section class="modulo"><h2>Soluções dos exercícios</h2>'
    for a in arqs:
        t = re.sub(r"^// (exemplo|captura): .*\n", "", a.read_text(), flags=re.M).strip()
        s += f"<h3><code>solucoes/{html.escape(a.name)}</code></h3>" + highlight(t, SwiftLexer(), HtmlFormatter(noclasses=True, style="xcode"))
    return s + "</section>"


def pronto(pdf):
    """O Chrome terminou de gravar quando o arquivo acaba em %%EOF."""
    return pdf.exists() and pdf.read_bytes()[-16:].rstrip().endswith(b"%%EOF")


def imprimir(corpo, destino, titulo):
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as tmp:
        pag, novo = Path(tmp) / "p.html", Path(tmp) / "saida.pdf"
        pag.write_text(f'<!doctype html><html lang="pt-BR"><meta charset="utf-8"><title>{html.escape(titulo)}</title><style>{CSS}</style><body>{corpo}</body></html>')
        destino.parent.mkdir(exist_ok=True)
        # O Chrome pode demorar a fechar: esperamos o arquivo e encerramos só este processo.
        chrome = subprocess.Popen(
            [CHROME, "--headless=new", "--disable-gpu", "--no-first-run", "--disable-background-networking", "--disable-component-update",
             "--disable-extensions", f"--user-data-dir={tmp}/perfil", "--allow-file-access-from-files", "--no-pdf-header-footer",
             "--generate-pdf-document-outline", f"--print-to-pdf={novo}", pag.as_uri()],
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
        try:
            limite = time.monotonic() + 180
            while not pronto(novo):
                if time.monotonic() > limite:
                    raise TimeoutError(f"o Chrome não gerou {destino.name}")
                time.sleep(0.3)
            destino.write_bytes(novo.read_bytes())
        finally:
            try:
                os.killpg(chrome.pid, signal.SIGTERM)
            except (ProcessLookupError, PermissionError):
                pass  # o Chrome já tinha fechado (no macOS, isso pode aparecer como PermissionError)
            chrome.wait()
    return destino


def main():
    for r in MODULOS:
        preencher(r)
    print(f"{len(MODULOS)} aulas atualizadas")
    if "--md" in sys.argv:
        return
    titulo = lambda r: re.search(r"^# (.+)$", r.read_text(), re.M)[1]
    tarefas = []
    completo = ('<div class="capa"><h1>Aprenda SwiftUI do zero à App Store</h1><p>19 módulos, da primeira ideia à publicação</p></div>'
                '<section class="modulo sumario"><h1>Sumário</h1>')
    nivel = ""
    for r in MODULOS:
        n = r.parent.parent.name[0]
        if n != nivel:
            completo += ("</ul>" if nivel else "") + f"<h3>{NIVEIS[n]}</h3><ul>"
            nivel = n
        completo += f'<li><a href="#m{r.parent.name[7:9]}">{html.escape(titulo(r))}</a></li>'
    completo += '</ul><h3>Consulta</h3><ul><li><a href="#dicionario">Dicionário de funções</a></li><li><a href="#glossario">Glossário</a></li></ul></section>' + para_html(RAIZ / "README.md", "inicio")
    for r in MODULOS:
        sol = solucoes_html(r.parent)
        partes = [x for x in sorted(r.parent.glob("*.md")) if x != r]
        extra = "".join(para_html(x, f"p{x.name[0]}") for x in partes) + "".join(para_html(x) for x in sorted((r.parent / "loja").glob("*.md")))
        completo += para_html(r, f"m{r.parent.name[7:9]}") + sol + extra
        tarefas.append((para_html(r) + sol + extra, r.parent / f"{r.parent.name}.pdf", titulo(r)))
    completo += para_html(RAIZ / "DICIONARIO.md", "dicionario") + para_html(RAIZ / "GLOSSARIO.md", "glossario")
    # Todo .md que não é aula também ganha um PDF ao lado, com o mesmo nome.
    for md in [*RAIZ.glob("*.md"), *RAIZ.glob("5-*/*/loja/*.md"), *RAIZ.glob("4-*/modulo-*/[0-9]-*.md"), RAIZ / "ferramentas/LEIA-ME.md"]:
        tarefas.append((para_html(md), md.with_suffix(".pdf"), titulo(md)))
    tarefas.insert(0, (completo, RAIZ / "pdf/curso-completo.pdf", "Aprenda SwiftUI do zero à App Store"))
    with ThreadPoolExecutor(4) as ex:
        for d in ex.map(lambda t: imprimir(*t), tarefas):
            print("PDF:", d.relative_to(RAIZ), flush=True)


if __name__ == "__main__":
    main()
