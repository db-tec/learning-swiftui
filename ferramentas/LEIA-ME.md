# Ferramentas do curso

Você só precisa desta pasta se quiser alterar o material.

| Arquivo | O que faz |
|---|---|
| `gerar.py` | Copia o código dos exemplos para as aulas e cria os PDFs |
| `diagramas.py` | Cria os desenhos em SVG |
| `projeto_xcode.py` | Atualiza o app Laboratório quando há exemplo novo |
| `saidas/` | Resultado dos exemplos executados no Terminal |

## Preparar (uma vez)

```bash
python3 -m venv .venv
.venv/bin/pip install markdown pygments
```

O PDF usa o Google Chrome instalado no Mac.

## Atualizar

Execute na pasta `learning`:

```bash
python3 ferramentas/projeto_xcode.py
.venv/bin/python ferramentas/gerar.py
```

O código nas aulas fica entre `<!-- codigo: ... -->` e `<!-- fim -->`. Edite o arquivo `.swift`, não o trecho dentro da aula.

As imagens das telas não são refeitas sozinhas. Se mudar um exemplo, tire outra captura com `⌘ S` no simulador e substitua o arquivo em `imagens/`.
