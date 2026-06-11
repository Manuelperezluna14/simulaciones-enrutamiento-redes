#!/usr/bin/env python3
"""
Validador del proyecto TFG sin MATLAB.
- Comprueba referencias entre scripts y utils/
- Ejecuta tests unitarios de la logica de algoritmos (port Python)
"""

from __future__ import annotations

import math
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
UTILS = ROOT / "utils"

UTIL_FUNCTIONS = {
    "dijkstraShortestPath",
    "eliminarRutaAnterior",
    "agregarNuevoCamino",
    "calcularDistanciaTotal",
    "generarRedMST",
    "visualizarMST",
    "solicitarParametrosSimulacion",
    "simularEnrutamientoPaquetes",
    "animarRuta",
    "addUtilsPath",
}

SCRIPT_EXPECTED_CALLS = {
    "entrega.m": {
        "generarRedMST",
        "visualizarMST",
        "solicitarParametrosSimulacion",
        "simularEnrutamientoPaquetes",
    },
    "spanningtree.m": {"generarRedMST", "visualizarMST"},
    "spanningtreerutadist.m": {
        "generarRedMST",
        "visualizarMST",
        "solicitarParametrosSimulacion",
        "simularEnrutamientoPaquetes",
    },
    "arreglo2.m": {"solicitarParametrosSimulacion", "simularEnrutamientoPaquetes"},
    "tfg.m": {"dijkstraShortestPath"},
    "graficacion.m": {
        "solicitarParametrosSimulacion",
        "simularEnrutamientoPaquetes",
        "animarRuta",
    },
    "graficacion1.m": {
        "solicitarParametrosSimulacion",
        "simularEnrutamientoPaquetes",
        "animarRuta",
    },
}

MATLAB_KEYWORDS = {
    "if",
    "else",
    "elseif",
    "end",
    "for",
    "while",
    "function",
    "return",
    "break",
    "continue",
    "switch",
    "case",
    "otherwise",
    "try",
    "catch",
    "persistent",
    "global",
}


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="replace")


def defined_utils() -> set[str]:
    names = set()
    for path in UTILS.glob("*.m"):
        match = re.match(r"function\s+(?:\[[^\]]+\]|\w+)\s*=\s*(\w+)", read_text(path))
        if match:
            names.add(match.group(1))
        else:
            match = re.match(r"function\s+(\w+)", read_text(path))
            if match:
                names.add(match.group(1))
    return names


def extract_calls(content: str) -> set[str]:
    calls = set()
    for match in re.finditer(r"(?<![\w.])\b([A-Za-z]\w*)\s*\(", content):
        name = match.group(1)
        if name not in MATLAB_KEYWORDS:
            calls.add(name)
    return calls


def check_addpath(content: str, path: Path) -> list[str]:
    issues = []
    if path.parent == ROOT and path.name != "addUtilsPath.m":
        uses_utils = bool(extract_calls(content) & UTIL_FUNCTIONS)
        if uses_utils and "addpath" not in content:
            issues.append(f"{path.name}: usa utils/ pero no llama a addpath")
    return issues


def check_syntax_basic(path: Path) -> list[str]:
    content = read_text(path)
    issues = []
    if "function" in content:
        func_count = len(re.findall(r"^\s*function\b", content, re.MULTILINE))
        end_count = len(re.findall(r"^\s*end\s*(?:%.*)?$", content, re.MULTILINE))
        if end_count < func_count:
            issues.append(
                f"{path.name}: posible 'end' faltante "
                f"(function={func_count}, end={end_count})"
            )
    return issues


def dijkstra(adyacencia: list[list[float]], inicio: int, fin: int) -> tuple[list[int], float]:
    n = len(adyacencia)
    dist = [math.inf] * n
    visitado = [False] * n
    prev = [0] * n
    dist[inicio - 1] = 0

    for _ in range(n):
        mejor = math.inf
        actual = 0
        for i in range(n):
            if not visitado[i] and dist[i] < mejor:
                mejor = dist[i]
                actual = i + 1
        if actual == 0:
            break
        visitado[actual - 1] = True
        for j in range(n):
            peso = adyacencia[actual - 1][j]
            if peso and not visitado[j]:
                nueva = dist[actual - 1] + peso
                if nueva < dist[j]:
                    dist[j] = nueva
                    prev[j] = actual

    ruta = [fin]
    while prev[ruta[0] - 1] != 0:
        ruta.insert(0, prev[ruta[0] - 1])
    return ruta, dist[fin - 1]


def eliminar_ruta_anterior(adyacencia, caminos):
    nueva = [row[:] for row in adyacencia]
    for camino in caminos:
        ruta = camino["ruta"]
        for i in range(len(ruta) - 1):
            a, b = ruta[i] - 1, ruta[i + 1] - 1
            nueva[a][b] = 0
            nueva[b][a] = 0
    return nueva


def agregar_nuevo_camino(caminos, ruta, paquetes_restantes, paquetes_nodo):
    num = paquetes_nodo if paquetes_restantes > paquetes_nodo else paquetes_restantes
    caminos.append({"ruta": ruta, "numPaquetes": num})
    return caminos


def calcular_distancia_total(adyacencia, ruta):
    total = 0.0
    for i in range(len(ruta) - 1):
        total += adyacencia[ruta[i] - 1][ruta[i + 1] - 1]
    return total


def simular_paquetes(adyacencia, params):
    resultados = []
    for nodo_salida, energia in zip(params["nodosSalida"], params["energiasSalida"]):
        caminos = []
        if not (1 <= params["nodoEntrada"] <= params["numNodos"] and 1 <= nodo_salida <= params["numNodos"]):
            resultados.append([])
            continue

        num_paquetes = math.ceil(energia / params["tamanoPaquete"])
        paquetes_nodo = params["flujoMaximo"] / params["tamanoPaquete"]
        rutas = math.ceil(energia / params["flujoMaximo"])
        paquetes_restantes = num_paquetes

        for j in range(rutas):
            ruta, _ = dijkstra(adyacencia, params["nodoEntrada"], nodo_salida)
            if j > 0:
                adj = eliminar_ruta_anterior(adyacencia, caminos)
                ruta, _ = dijkstra(adj, params["nodoEntrada"], nodo_salida)

            if not any(c["ruta"] == ruta for c in caminos):
                caminos = agregar_nuevo_camino(caminos, ruta, paquetes_restantes, paquetes_nodo)
            paquetes_restantes -= paquetes_nodo

        resultados.append(caminos)
    return resultados


def run_unit_tests() -> list[str]:
    failures = []

    adj = [
        [0, 1, 4, 0],
        [1, 0, 2, 5],
        [4, 2, 0, 1],
        [0, 5, 1, 0],
    ]
    ruta, dist = dijkstra(adj, 1, 4)
    if ruta != [1, 2, 3, 4]:
        failures.append(f"Dijkstra: ruta esperada [1,2,3,4], obtuvo {ruta}")
    if dist != 4:
        failures.append(f"Dijkstra: distancia esperada 4, obtuvo {dist}")

    dist_total = calcular_distancia_total(adj, [1, 2, 3, 4])
    if abs(dist_total - 4) > 1e-9:
        failures.append(f"calcularDistanciaTotal: esperado 4, obtuvo {dist_total}")

    caminos = [{"ruta": [1, 2, 3]}]
    nueva = eliminar_ruta_anterior(adj, caminos)
    if nueva[0][1] != 0 or nueva[1][0] != 0:
        failures.append("eliminarRutaAnterior: no elimino arista (1,2)")

    caminos = agregar_nuevo_camino([], [1, 4], 10, 3)
    if caminos[0]["numPaquetes"] != 3:
        failures.append("agregarNuevoCamino: paquetes incorrectos")

    params = {
        "numNodos": 4,
        "nodoEntrada": 1,
        "nodosSalida": [4],
        "energiasSalida": [6],
        "flujoMaximo": 2,
        "tamanoPaquete": 1,
    }
    res = simular_paquetes(adj, params)
    if not res or not res[0]:
        failures.append("simularEnrutamientoPaquetes: sin rutas generadas")
    elif sum(c["numPaquetes"] for c in res[0]) < 1:
        failures.append("simularEnrutamientoPaquetes: sin paquetes asignados")

    return failures


def main() -> int:
    print("=" * 60)
    print("VALIDACION DEL PROYECTO TFG (sin MATLAB)")
    print("=" * 60)

    errors: list[str] = []
    warnings: list[str] = []

    defined = defined_utils()
    missing_defs = UTIL_FUNCTIONS - defined
    if missing_defs:
        errors.append(f"Funciones utils/ no encontradas: {sorted(missing_defs)}")

    for util_file in UTILS.glob("*.m"):
        errors.extend(check_syntax_basic(util_file))

    for script in sorted(ROOT.glob("*.m")):
        content = read_text(script)
        errors.extend(check_syntax_basic(script))
        errors.extend(check_addpath(content, script))

        expected = SCRIPT_EXPECTED_CALLS.get(script.name)
        if expected:
            calls = extract_calls(content)
            missing_calls = expected - calls
            if missing_calls:
                errors.append(f"{script.name}: faltan llamadas esperadas {sorted(missing_calls)}")

        utils_used = extract_calls(content) & UTIL_FUNCTIONS
        unknown_utils = utils_used - defined
        if unknown_utils:
            errors.append(f"{script.name}: llama a utils inexistentes {sorted(unknown_utils)}")

    standalone = {"prueba.m", "spanningtreeconexion.m", "generar_arbol_aleatorio.m"}
    for name in standalone:
        path = ROOT / name
        if not path.exists():
            errors.append(f"Falta script esperado: {name}")
        else:
            warnings.append(
                f"{name}: requiere MATLAB (graph/digraph/plot); no validado en ejecucion"
            )

    print("\n--- Tests unitarios de algoritmos ---")
    test_failures = run_unit_tests()
    if test_failures:
        for fail in test_failures:
            errors.append(f"TEST: {fail}")
        print("FALLIDOS")
    else:
        print("OK (Dijkstra, distancias, rutas, simulacion)")

    print("\n--- Resultado ---")
    if warnings:
        print(f"\nAvisos ({len(warnings)}):")
        for w in warnings:
            print(f"  ! {w}")

    if errors:
        print(f"\nErrores ({len(errors)}):")
        for e in errors:
            print(f"  X {e}")
        print("\nVALIDACION FALLIDA")
        return 1

    print("\nVALIDACION ESTATICA Y LOGICA: OK")
    print(
        "Nota: la ejecucion completa en MATLAB (graficos, input, toolbox graph)\n"
        "no se pudo probar porque MATLAB no esta instalado en este entorno."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
