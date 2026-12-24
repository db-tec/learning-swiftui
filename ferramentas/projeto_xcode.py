#!/usr/bin/env python3
"""Cria os projetos do Xcode e o catálogo do Laboratório a partir das pastas."""
import re
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent


def uid(n):
    return f"{n:024X}"


def ajustes(d):
    return "".join(f'\t\t\t\t{k} = "{v}";\n' for k, v in sorted(d.items()))


def projeto(destino, nome, grupos, bundle, exibicao, testes=None, extra=None):
    """grupos: lista de (nome exibido, caminho relativo ao projeto)."""
    ids = {k: uid(i) for i, k in enumerate(
        ["proj", "main", "prods", "app", "alvo", "src", "res", "frm", "cfgP", "cfgA", "PD", "PR", "AD", "AR",
         "tprod", "talvo", "tsrc", "tres", "tfrm", "cfgT", "TD", "TR", "tgrupo", "proxy", "dep"], 1)}
    gs = [(uid(100 + i), n, c) for i, (n, c) in enumerate(grupos)]
    o = []
    add = o.append
    add(f'\t\t{ids["app"]} = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = {nome}.app; sourceTree = BUILT_PRODUCTS_DIR; }};')
    for i, n, c in gs + ([(ids["tgrupo"], testes, testes)] if testes else []):
        add(f'\t\t{i} = {{isa = PBXFileSystemSynchronizedRootGroup; name = "{n}"; path = "{c}"; sourceTree = "<group>"; }};')
    filhos = [i for i, _, _ in gs] + ([ids["tgrupo"]] if testes else []) + [ids["prods"]]
    add(f'\t\t{ids["main"]} = {{isa = PBXGroup; children = ({", ".join(filhos)}, ); sourceTree = "<group>"; }};')
    prods = [ids["app"]] + ([ids["tprod"]] if testes else [])
    add(f'\t\t{ids["prods"]} = {{isa = PBXGroup; children = ({", ".join(prods)}, ); name = Products; sourceTree = "<group>"; }};')

    def alvo(a, s, r, f, cfg, prod, n, tipo, sync, deps=""):
        for x, isa in ((s, "Sources"), (r, "Resources"), (f, "Frameworks")):
            add(f'\t\t{x} = {{isa = PBX{isa}BuildPhase; buildActionMask = 2147483647; files = (); runOnlyForDeploymentPostprocessing = 0; }};')
        add(f'\t\t{a} = {{isa = PBXNativeTarget; buildConfigurationList = {cfg}; buildPhases = ({s}, {f}, {r}, ); buildRules = (); dependencies = ({deps}); fileSystemSynchronizedGroups = ({", ".join(sync)}, ); name = {n}; productName = {n}; productReference = {prod}; productType = "{tipo}"; }};')

    alvo(ids["alvo"], ids["src"], ids["res"], ids["frm"], ids["cfgA"], ids["app"], nome,
         "com.apple.product-type.application", [i for i, _, _ in gs])
    comum = {"SWIFT_VERSION": "6.0", "SWIFT_DEFAULT_ACTOR_ISOLATION": "MainActor", "CODE_SIGN_STYLE": "Automatic",
             "GENERATE_INFOPLIST_FILE": "YES", "MARKETING_VERSION": "1.0", "CURRENT_PROJECT_VERSION": "1",
             "PRODUCT_NAME": "$(TARGET_NAME)"}
    app = {**comum, "PRODUCT_BUNDLE_IDENTIFIER": bundle, "TARGETED_DEVICE_FAMILY": "1",
           "INFOPLIST_KEY_CFBundleDisplayName": exibicao, "INFOPLIST_KEY_UILaunchScreen_Generation": "YES",
           "INFOPLIST_KEY_UIApplicationSceneManifest_Generation": "YES",
           "INFOPLIST_KEY_UISupportedInterfaceOrientations": "UIInterfaceOrientationPortrait",
           "ENABLE_PREVIEWS": "YES", "LD_RUNPATH_SEARCH_PATHS": "$(inherited) @executable_path/Frameworks", **(extra or {})}
    base = {"IPHONEOS_DEPLOYMENT_TARGET": "18.0", "SDKROOT": "iphoneos", "ALWAYS_SEARCH_USER_PATHS": "NO",
            "CLANG_ENABLE_MODULES": "YES", "ENABLE_USER_SCRIPT_SANDBOXING": "YES", "STRING_CATALOG_GENERATE_SYMBOLS": "NO"}
    deb = {**base, "ONLY_ACTIVE_ARCH": "YES", "SWIFT_OPTIMIZATION_LEVEL": "-Onone", "ENABLE_TESTABILITY": "YES",
           "SWIFT_ACTIVE_COMPILATION_CONDITIONS": "DEBUG", "DEBUG_INFORMATION_FORMAT": "dwarf"}
    rel = {**base, "SWIFT_COMPILATION_MODE": "wholemodule", "VALIDATE_PRODUCT": "YES", "DEBUG_INFORMATION_FORMAT": "dwarf-with-dsym"}

    def cfg(lista, d, r, sd, sr):
        for i, n, s in ((d, "Debug", sd), (r, "Release", sr)):
            add(f'\t\t{i} = {{isa = XCBuildConfiguration; buildSettings = {{\n{ajustes(s)}\t\t\t}}; name = {n}; }};')
        add(f'\t\t{lista} = {{isa = XCConfigurationList; buildConfigurations = ({d}, {r}, ); defaultConfigurationIsVisible = 0; defaultConfigurationName = Release; }};')

    cfg(ids["cfgP"], ids["PD"], ids["PR"], deb, rel)
    cfg(ids["cfgA"], ids["AD"], ids["AR"], app, app)
    alvos = [ids["alvo"]]
    if testes:
        add(f'\t\t{ids["tprod"]} = {{isa = PBXFileReference; explicitFileType = wrapper.cfbundle; includeInIndex = 0; path = {testes}.xctest; sourceTree = BUILT_PRODUCTS_DIR; }};')
        add(f'\t\t{ids["proxy"]} = {{isa = PBXContainerItemProxy; containerPortal = {ids["proj"]}; proxyType = 1; remoteGlobalIDString = {ids["alvo"]}; remoteInfo = {nome}; }};')
        add(f'\t\t{ids["dep"]} = {{isa = PBXTargetDependency; target = {ids["alvo"]}; targetProxy = {ids["proxy"]}; }};')
        alvo(ids["talvo"], ids["tsrc"], ids["tres"], ids["tfrm"], ids["cfgT"], ids["tprod"], testes,
             "com.apple.product-type.bundle.unit-test", [ids["tgrupo"]], ids["dep"] + ", ")
        t = {**comum, "PRODUCT_BUNDLE_IDENTIFIER": bundle + ".tests", "BUNDLE_LOADER": "$(TEST_HOST)",
             "TEST_HOST": f"$(BUILT_PRODUCTS_DIR)/{nome}.app/{nome}"}
        cfg(ids["cfgT"], ids["TD"], ids["TR"], t, t)
        alvos.append(ids["talvo"])
    add(f'\t\t{ids["proj"]} = {{isa = PBXProject; attributes = {{BuildIndependentTargetsInParallel = 1; LastUpgradeCheck = 2700; }}; buildConfigurationList = {ids["cfgP"]}; developmentRegion = "pt-BR"; hasScannedForEncodings = 0; knownRegions = (en, Base, "pt-BR", ); mainGroup = {ids["main"]}; preferredProjectObjectVersion = 77; productRefGroup = {ids["prods"]}; projectDirPath = ""; projectRoot = ""; targets = ({", ".join(alvos)}, ); }};')
    pasta = destino / f"{nome}.xcodeproj"
    pasta.mkdir(parents=True, exist_ok=True)
    (pasta / "project.pbxproj").write_text(
        "// !$*UTF8*$!\n{\n\tarchiveVersion = 1;\n\tclasses = {};\n\tobjectVersion = 77;\n\tobjects = {\n"
        + "\n".join(o) + f'\n\t}};\n\trootObject = {ids["proj"]};\n}}\n')


def catalogo():
    grupos, exemplos, capturas = [("Laboratorio", "Laboratorio")], [], []
    for pasta in sorted(RAIZ.glob("[1-3]-*/modulo-*/*")):
        if pasta.name not in ("exemplos", "solucoes"):
            continue
        achou = False
        for arq in sorted(pasta.glob("*.swift")):
            txt = arq.read_text()
            m = re.search(r"^// exemplo: (.+)$", txt, re.M)
            if not m:
                continue
            achou = True
            mod = pasta.parent.name[7:9]
            caps = re.findall(r"^// captura: (\S+) \| (.+)$", txt, re.M)
            expr = dict(caps).get(arq.stem, f"{arq.stem}()")
            exemplos.append((arq.stem, f"Módulo {mod}", m[1], expr))
            capturas += [(n, f"Módulo {mod}", m[1], e) for n, e in caps if n != arq.stem]
        if achou:
            grupos.append((f"{pasta.parent.name[:9]}-{pasta.name}", f"../{pasta.relative_to(RAIZ)}"))

    def linha(i, m, t, e):
        return f'        Exemplo(id: "{i}", modulo: "{m}", titulo: "{t}") {{ AnyView({e}) }},\n'
    (RAIZ / "laboratorio/Laboratorio/Catalogo.swift").write_text(
        "// Arquivo gerado por ferramentas/projeto_xcode.py. Não edite à mão.\nimport SwiftData\nimport SwiftUI\n\nenum Catalogo {\n"
        "    static let exemplos: [Exemplo] = [\n" + "".join(linha(*x) for x in exemplos)
        + "    ]\n\n    static let capturas: [Exemplo] = [\n" + "".join(linha(*x) for x in capturas) + "    ]\n}\n")
    return grupos, [x[0] for x in exemplos + capturas]


if __name__ == "__main__":
    grupos, nomes = catalogo()
    projeto(RAIZ / "laboratorio", "Laboratorio", grupos, "com.exemplo.laboratorio", "Laboratório")
    app = RAIZ / "5-projeto-final/modulo-18-meu-ritmo/app"
    if not (app / "MeuRitmo.xcodeproj").exists():  # nunca sobrescreve o projeto do aluno
        projeto(app, "MeuRitmo", [("MeuRitmo", "MeuRitmo")], "com.exemplo.meuritmo", "Meu Ritmo", "MeuRitmoTests",
                {"ASSETCATALOG_COMPILER_APPICON_NAME": "AppIcon", "INFOPLIST_KEY_ITSAppUsesNonExemptEncryption": "NO",
                 "INFOPLIST_KEY_LSApplicationCategoryType": "public.app-category.healthcare-fitness"})
    print(f"{len(nomes)} telas no catálogo")
    (RAIZ / "ferramentas/.telas.txt").write_text("\n".join(nomes) + "\n")
