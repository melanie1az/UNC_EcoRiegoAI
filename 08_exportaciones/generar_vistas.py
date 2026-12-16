"""Dibuja las vistas VW-C1, VW-C2, VW-C3, VW-C4 y VW-TR a partir de los
archivos de 07_sysml/, con Graphviz (dot).

Se usa porque la licencia de Syside no permite abrir ni exportar diagramas.
El script no agrega nada que no esté en el modelo: lee las declaraciones
(part def, requirement def, use case def, part, port, flow, dependency)
y dibuja solo lo que la vista expone.

Uso, desde la raíz del repositorio:
    python3 08_exportaciones/generar_vistas.py
Requiere Python 3 y Graphviz (comando dot).
"""
import os
import re
import subprocess
import sys
import textwrap

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SYSML = os.path.join(RAIZ, "07_sysml")
SALIDA = os.path.join(RAIZ, "08_exportaciones")
FUENTE = "Arial"


# ---------------------------------------------------------------------------
# Lectura del modelo
# ---------------------------------------------------------------------------
def leer(nombre):
    """Texto del archivo con los doc /* */ cambiados por doc "..." y sin
    los demás comentarios, para que el texto de un comentario nunca se
    confunda con una declaración."""
    with open(os.path.join(SYSML, nombre), encoding="utf-8") as f:
        t = f.read()
    t = re.sub(r"\bdoc\s*/\*(.*?)\*/",
               lambda m: 'doc "' + " ".join(m.group(1).split()).replace('"', "'") + '"',
               t, flags=re.S)
    t = re.sub(r"/\*.*?\*/", "", t, flags=re.S)
    t = re.sub(r"//[^\n]*", "", t)
    return t


def cuerpo(texto, inicio):
    """Contenido entre la llave que abre en `inicio` y su llave de cierre."""
    nivel = 0
    for i in range(inicio, len(texto)):
        if texto[i] == "{":
            nivel += 1
        elif texto[i] == "}":
            nivel -= 1
            if nivel == 0:
                return texto[inicio + 1:i]
    raise ValueError("llave sin cerrar")


def bloques(texto, patron):
    """Declaraciones con cuerpo { } que cumplen `patron` (el patrón termina
    justo antes de la llave)."""
    for m in re.finditer(patron + r"\s*\{", texto):
        yield m, cuerpo(texto, m.end() - 1)


def doc(c):
    m = re.search(r'\bdoc "([^"]*)"', c)
    return m.group(1) if m else ""


# ---------------------------------------------------------------------------
# Dibujo
# ---------------------------------------------------------------------------
def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def lineas(s, ancho=46):
    return "<br/>".join(esc(x) for x in textwrap.wrap(s, ancho))


def caja(estereotipo, titulo, filas=(), fondo="white", borde="black", punteada=False):
    """Nodo con compartimentos al estilo SysML: estereotipo, nombre y filas."""
    estilo = ' style="dashed"' if punteada else ""
    html = (f'<table border="1" cellborder="0" cellspacing="0" cellpadding="3" '
            f'bgcolor="{fondo}" color="{borde}"{estilo}>'
            f'<tr><td><font point-size="9"><i>«{estereotipo}»</i></font></td></tr>'
            f'<tr><td><b>{esc(titulo)}</b></td></tr>')
    if filas:
        html += '<hr/>'
        for f in filas:
            html += f'<tr><td align="left" balign="left">{f}</td></tr>'
    return f"<{html}</table>>"


def titulo(vista, nombre, archivo):
    return (f'label=<<b>{vista} {nombre}</b><br/><font point-size="10">'
            f'Dibujada con Graphviz a partir de 07_sysml/{archivo}</font>>, '
            f'labelloc=t, fontsize=14, fontname="{FUENTE}"')


def dibujar(nombre_png, dot):
    ruta = os.path.join(SALIDA, nombre_png)
    subprocess.run(["dot", "-Tpng", "-Gdpi=150", "-o", ruta],
                   input="\n".join(dot), text=True, check=True)
    print("ok", nombre_png)


CABECERA = [f'node [shape=plain, fontname="{FUENTE}", fontsize=10];',
            f'edge [fontname="{FUENTE}", fontsize=9];']


# ---------------------------------------------------------------------------
# VW-C1 Stakeholders y necesidades
# ---------------------------------------------------------------------------
def vw_c1():
    t = leer("02_StakeholdersNecesidades.sysml")
    st = [(m.group(1), m.group(2), doc(c))
          for m, c in bloques(t, r"part def <'(ST-\d+)'>\s*(\w+)")]
    m_abs, c_abs = next(bloques(t, r"abstract requirement def (\w+)"))
    ne = []
    for m, c in bloques(t, r"requirement def <'(NE-\d+)'>\s*(\w+)\s*:>\s*(\w+)"):
        ne.append(dict(id=m.group(1), nombre=m.group(2), sup=m.group(3), doc=doc(c),
                       st=re.findall(r"stakeholder \w+ : (\w+);", c),
                       prio=re.search(r'prioridad = "([^"]*)"', c).group(1)))

    dot = ["digraph VW_C1 {",
           f"graph [rankdir=LR, ordering=out, nodesep=0.15, ranksep=1.0, pad=0.3, {titulo('VW-C1', 'vistaStakeholdersNecesidades', '02_StakeholdersNecesidades.sysml')}];",
           *CABECERA]
    for i, n, d in st:
        clase = d.split(".")[0]
        dot.append(f'{n} [label={caja("part def", f"<{i}> {n}", [esc(clase)], fondo="#fdf6e3")}];')
    for x in ne:
        filas = [lineas(x["doc"]), f'prioridad = "{esc(x["prio"])}"']
        dot.append(f'{x["nombre"]} [label={caja("requirement def", "<" + x["id"] + "> " + x["nombre"], filas, fondo="#eef6f0")}];')
    filas_abs = [esc(" ".join(s.split())) for s in re.findall(r"((?:subject|attribute) [^;]+);", c_abs)]
    dot.append(f'{m_abs.group(1)} [label={caja("requirement def", m_abs.group(1) + " (abstract)", filas_abs, punteada=True)}];')
    for x in ne:
        for s in x["st"]:
            dot.append(f'{s} -> {x["nombre"]} [arrowhead=none, color="#555555"];')
        dot.append(f'{x["nombre"]} -> {x["sup"]} [arrowhead=empty];')
    dot.append('leyenda [label=<<table border="0" cellpadding="2"><tr><td align="left">'
               'Línea simple: stakeholder declarado en la necesidad<br/>'
               'Flecha con triángulo vacío: especialización (:&gt;)</td></tr></table>>, fontsize=9];')
    dot.append("}")
    dibujar("VW-C1_stakeholders_necesidades.png", dot)
    return len(st), len(ne)


# ---------------------------------------------------------------------------
# VW-C2 Casos de uso
# ---------------------------------------------------------------------------
SISTEMAS_EXTERNOS = {"FuenteAguaBomba", "RedConectividad", "ServicioMeteorologico"}


def vw_c2():
    t = leer("03_CasosDeUso.sysml")
    expuestos = re.findall(r"expose (\w+);", t)
    ucs = []
    for m, c in bloques(t, r"use case def <'(UC-\d+)'>\s*(\w+)"):
        sujeto = re.search(r"subject (\w+) : (\w+);", c)
        ucs.append(dict(id=m.group(1), nombre=m.group(2), sujeto=sujeto.groups(),
                        actores=re.findall(r"actor (\w+) : (\w+);", c)))
    assert [u["nombre"] for u in ucs] == expuestos, "la vista no expone los mismos casos de uso"

    dot = ["digraph VW_C2 {",
           f"graph [rankdir=LR, mclimit=0.01, remincross=false, nodesep=0.25, ranksep=1.3, pad=0.3, {titulo('VW-C2', 'vistaCasosUso', '03_CasosDeUso.sysml')}];",
           *CABECERA]
    actores = {}
    for u in ucs:
        for a, tipo in u["actores"]:
            actores[a] = tipo
    for a, tipo in actores.items():
        dot.append(f'{a} [label={caja("actor", f"{a} : {tipo}", fondo="#fdf6e3")}];')
    s_nombre, s_tipo = ucs[0]["sujeto"]
    dot.append(f'subgraph cluster_sujeto {{ label=<«subject» {s_nombre} : {s_tipo}>; '
               f'fontname="{FUENTE}"; fontsize=11; style=rounded; color="#1f4e79";')
    for u in ucs:
        nombre = re.sub(r"^UC\d+_", "", u["nombre"])
        dot.append(f'{u["nombre"]} [shape=ellipse, style=filled, fillcolor="#eef6f0", '
                   f'label=<<font point-size="9"><i>«use case def»</i></font><br/><b>{u["id"]}</b><br/>{nombre}>];')
    # mantener UC-01 a UC-09 en orden de arriba hacia abajo (en LR la cadena va de abajo hacia arriba)
    dot.append("{rank=same; " + "; ".join(u["nombre"] for u in ucs) + ";}")
    dot.append(" -> ".join(u["nombre"] for u in reversed(ucs)) + " [style=invis];")
    dot.append("}")
    for u in ucs:
        for a, tipo in u["actores"]:
            if tipo in SISTEMAS_EXTERNOS:   # sistemas externos a la derecha
                dot.append(f'{u["nombre"]} -> {a} [arrowhead=none];')
            else:                           # personas a la izquierda
                dot.append(f'{a} -> {u["nombre"]} [arrowhead=none];')
    dot.append("}")
    dibujar("VW-C2_casos_uso.png", dot)
    return len(actores), len(ucs), sum(len(u["actores"]) for u in ucs)


# ---------------------------------------------------------------------------
# VW-C3 Contexto
# ---------------------------------------------------------------------------
IZQUIERDA = ["parcela", "ambiente", "bomba", "red", "meteorologia"]   # entorno físico y técnico
ESTILO_FLUJO = {"información": 'style=solid, color="#1f4e79"',
                "materia": 'style=bold, color="#2e7d32"',
                "energía": 'style=dashed, color="#c77700"'}


def vw_c3():
    t = leer("04_ContextoSistema.sysml")
    tipo_flujo = {}
    for m, c in bloques(t, r"item def (\w+)"):
        clase = re.match(r"FL-\d+ \((\w+)", doc(c)).group(1)
        tipo_flujo[m.group(1)] = clase
    m_ctx, c_ctx = next(bloques(t, r"part (contextoEcoRiego)"))
    partes = {}
    for m, c in bloques(c_ctx, r"part (\w+) : (\w+)"):
        partes[m.group(1)] = dict(tipo=m.group(2),
                                  puertos=re.findall(r"port (\w+) : (~?\w+);", c))
    flujos = re.findall(r"flow <'(FL-\d+)'>\s*\w+\s+of\s+(\w+)\s+from\s+([\w.]+)\s+to\s+([\w.]+)", c_ctx)
    soi = next(p for p in partes if p == "ecoRiego")
    externos = [p for p in partes if p != soi]
    derecha = [p for p in externos if p not in IZQUIERDA]
    puerto_de = {}      # entidad externa -> puerto del SoI que la conecta
    for _, _, a, b in flujos:
        pa, pb = a.split("."), b.split(".")
        if pa[0] == soi:
            puerto_de[pb[0]] = pa[1]
        else:
            puerto_de[pa[0]] = pb[1]

    dot = ["digraph VW_C3 {",
           f"graph [rankdir=LR, nodesep=0.35, ranksep=2.2, pad=0.3, {titulo('VW-C3', 'vistaContexto', '04_ContextoSistema.sysml')}];",
           *CABECERA]
    # SoI: una sola caja con sus puertos en el borde (caja negra)
    tipos_puerto = dict(partes[soi]["puertos"])
    izq = [puerto_de[p] for p in IZQUIERDA]
    der = [puerto_de[p] for p in derecha]
    filas = ""
    for i in range(max(len(izq), len(der))):
        celdas = ""
        for lado in (izq, der):
            if i < len(lado):
                p = lado[i]
                celdas += (f'<td port="{p}" border="1" bgcolor="white" align="left">'
                           f'{p} : {tipos_puerto[p]}</td>')
            else:
                celdas += "<td></td>"
        filas += f"<tr>{celdas}</tr>"
    dot.append(f'{soi} [label=<<table border="2" cellborder="0" cellspacing="4" cellpadding="4" '
               f'bgcolor="#dbe8f5" color="#1f4e79"><tr><td colspan="2"><font point-size="9"><i>«part» SoI, caja negra</i></font></td></tr>'
               f'<tr><td colspan="2"><b>{soi} : {partes[soi]["tipo"]}</b></td></tr>{filas}</table>>];')
    for p in externos:
        pu, ti = partes[p]["puertos"][0]
        etiqueta = caja("part", p + " : " + partes[p]["tipo"], [esc(pu + " : " + ti)], fondo="#fdf6e3")
        dot.append(f"{p} [label={etiqueta}];")
    for fl, item, a, b in flujos:
        origen, destino = a.split(".")[0], b.split(".")[0]
        clase = tipo_flujo[item]
        etiqueta = f'label="{fl} {item}\\n({clase})", {ESTILO_FLUJO[clase]}'
        ext = destino if origen == soi else origen
        lado_soi = f'{soi}:{puerto_de[ext]}:' + ("w" if ext in IZQUIERDA else "e")
        if ext in IZQUIERDA:     # la arista se declara de izquierda a derecha
            dot.append(f'{ext} -> {lado_soi} [{etiqueta}{", dir=back" if origen == soi else ""}];')
        else:
            dot.append(f'{lado_soi} -> {ext} [{etiqueta}{", dir=back" if destino == soi else ""}];')
    dot.append('leyenda [label=<<table border="0" cellpadding="2"><tr><td align="left">'
               '<font color="#1f4e79">Línea continua: información</font><br/>'
               '<font color="#2e7d32">Línea gruesa: materia</font><br/>'
               '<font color="#c77700">Línea discontinua: energía</font><br/>'
               'La punta indica el sentido del flujo</td></tr></table>>, fontsize=9];')
    dot.append("}")
    dibujar("VW-C3_contexto.png", dot)
    return len(externos), len(flujos)


# ---------------------------------------------------------------------------
# VW-C4 Medidas de efectividad
# ---------------------------------------------------------------------------
def vw_c4():
    t = leer("05_MedidasEfectividad.sysml")
    m_abs, c_abs = next(bloques(t, r"abstract requirement def (\w+)"))
    moes = []
    for m, c in bloques(t, r"requirement def <'(MOE-\d+)'>\s*(\w+)\s*:>\s*(\w+)"):
        moes.append(dict(id=m.group(1), nombre=m.group(2), sup=m.group(3), doc=doc(c),
                         unidad=re.search(r'unidad = "([^"]*)"', c).group(1),
                         meta=re.search(r"meta = ([\d.]+)", c).group(1),
                         restr=" ".join(re.search(r"require constraint \{(.*?)\}", c, re.S).group(1).split())))

    dot = ["digraph VW_C4 {",
           f"graph [rankdir=LR, nodesep=0.12, ranksep=1.2, pad=0.3, {titulo('VW-C4', 'vistaMedidasEfectividad', '05_MedidasEfectividad.sysml')}];",
           *CABECERA]
    filas_abs = [esc(" ".join(s.split())) for s in re.findall(r"((?:subject|attribute) [^;]+);", c_abs)]
    dot.append(f'{m_abs.group(1)} [label={caja("requirement def", m_abs.group(1) + " (abstract)", filas_abs, punteada=True)}];')
    for x in moes:
        filas = [lineas(x["doc"], 60),
                 f'unidad = "{esc(x["unidad"])}"   meta = {x["meta"]}',
                 f'require constraint {{ {esc(x["restr"])} }}']
        dot.append(f'{x["nombre"]} [label={caja("requirement def", "<" + x["id"] + "> " + x["nombre"], filas, fondo="#f3eef8")}];')
        dot.append(f'{x["nombre"]} -> {x["sup"]} [arrowhead=empty];')
    dot.append("}")
    dibujar("VW-C4_medidas_efectividad.png", dot)
    return len(moes)


# ---------------------------------------------------------------------------
# VW-TR Trazabilidad
# ---------------------------------------------------------------------------
def vw_tr():
    t = leer("06_Trazabilidad.sysml")
    deps = []
    for m in re.finditer(r"dependency <'([\w-]+)'>\s*from\s+(.*?)\s+to\s+(.*?);", t, re.S):
        origen = [x.strip().split("::")[-1] for x in m.group(2).split(",")]
        destino = [x.strip().split("::")[-1] for x in m.group(3).split(",")]
        deps.append((m.group(1), origen, destino))
    ctx = leer("04_ContextoSistema.sysml")
    flujos = {u: (fl, item) for fl, u, item in
              re.findall(r"flow <'(FL-\d+)'>\s*(\w+)\s+of\s+(\w+)", ctx)}

    def nodo(n):
        if n in flujos:
            return f'{n} [label={caja("flow", f"{flujos[n][0]} {flujos[n][1]}", fondo="#fdf6e3")}];'
        ident = re.match(r"([A-Z]+)(\d+)_", n)
        estereo = {"UC": "use case def", "NE": "requirement def", "MOE": "requirement def"}[ident.group(1)]
        fondo = {"UC": "#eef6f0", "NE": "#dbe8f5", "MOE": "#f3eef8"}[ident.group(1)]
        return f'{n} [label={caja(estereo, f"<{ident.group(1)}-{ident.group(2)}> {n}", fondo=fondo)}];'

    dot = ["digraph VW_TR {",
           f"graph [rankdir=LR, mclimit=0.01, remincross=false, nodesep=0.12, ranksep=1.6, pad=0.3, newrank=true, {titulo('VW-TR', 'vistaTrazabilidad', '06_Trazabilidad.sysml')}];",
           *CABECERA, 'edge [color="#444444", arrowhead=open];']
    vistos = set()
    for _, o, d in deps:
        for n in o + d:
            if n not in vistos:
                vistos.add(n)
                dot.append(nodo(n))

    # Cuatro columnas ordenadas de arriba hacia abajo: flujos, casos de uso,
    # necesidades y MoE. Cada flujo y cada MoE se ubica a la altura del primer
    # elemento que traza, para que las flechas no se crucen sin necesidad.
    num = lambda n: int(re.search(r"\d+", n).group())
    nes = sorted((n for n in vistos if n.startswith("NE")), key=num)
    ucs = sorted((n for n in vistos if n.startswith("UC")), key=num)
    destino_de = {}
    for _, o, d in deps:
        for a in o:
            destino_de.setdefault(a, []).extend(d)
    fls = sorted((n for n in vistos if n in flujos),
                 key=lambda n: (min(ucs.index(x) for x in destino_de[n]), num(n)))
    moes = sorted((n for n in vistos if n.startswith("MOE")),
                  key=lambda n: (min(nes.index(x) for x in destino_de[n]), num(n)))
    for columna in (fls, ucs, nes, moes):
        dot.append("{rank=same; " + "; ".join(columna) + ";}")
        dot.append(" -> ".join(columna) + " [style=invis];")
    aristas = 0
    for nombre, o, d in deps:
        for a in o:
            for b in d:
                aristas += 1
                if nombre.startswith("TR-MOE"):   # MoE a la derecha de la necesidad
                    dot.append(f'{b} -> {a} [dir=back, xlabel="{nombre}"];')
                else:
                    lbl = f', xlabel="{nombre}"' if nombre.startswith("TR-UC") else ""
                    dot.append(f'{a} -> {b} [{lbl.lstrip(", ")}];' if lbl else f'{a} -> {b};')
    dot.append('leyenda [label=<<table border="0" cellpadding="2"><tr><td align="left">'
               'Cada flecha es una dependency de 06_Trazabilidad.sysml y va del elemento que traza<br/>'
               'al elemento trazado: flujo a caso de uso (TR-FL01 a TR-FL09, una por caso de uso),<br/>'
               'caso de uso a necesidad (TR-UC) y MoE a necesidad (TR-MOE).</td></tr></table>>, fontsize=9];')
    dot.append("}")
    dibujar("VW-TR_trazabilidad.png", dot)
    return len(deps), aristas


if __name__ == "__main__":
    os.makedirs(SALIDA, exist_ok=True)
    solo = sys.argv[1:] or ["c1", "c2", "c3", "c4", "tr"]
    funciones = {"c1": vw_c1, "c2": vw_c2, "c3": vw_c3, "c4": vw_c4, "tr": vw_tr}
    for v in solo:
        print(v, funciones[v]())
