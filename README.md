# Simulación de enrutamiento de paquetes en redes (TFG)

Scripts en **MATLAB** para un Trabajo de Fin de Grado: generación de topologías de red, rutas con **Dijkstra** y reparto de **flujo de paquetes** entre varios destinos.

## Requisitos

- MATLAB R2016b o superior
- Toolbox **Graph and Network Algorithms** (`graph`, `digraph`, `minspantree`, etc.)

## Inicio rápido

```matlab
cd('D:\yo\uni\TFG\entregas')
simulacion   % Version definitiva (grafo aleatorio + rutas posibles)
entrega      % Alternativa con topologia MST
```

## Estructura del proyecto

```
entregas/
├── simulacion.m               # ★ Version definitiva (sep 2023, refactorizada)
├── entrega.m                  # Simulacion con topologia MST
├── spanningtree.m             # Solo generación y visualización de MST
├── spanningtreerutadist.m     # Como entrega.m + distancia por ruta
├── tfg.m                      # Prototipo simple de Dijkstra (10 nodos)
├── arreglo2.m                 # Simulación sobre grafo aleatorio binario
├── graficacion.m              # Simulación + animación de la última ruta
├── graficacion1.m             # Simulación + animación de cada ruta
├── generar_arbol_aleatorio.m  # Árbol aleatorio independiente
├── prueba.m                   # Grafo dirigido jerárquico (experimental)
├── spanningtreeconexion.m     # Variante de prueba.m
└── utils/                     # Funciones compartidas
    ├── dijkstraShortestPath.m
    ├── eliminarRutaAnterior.m
    ├── agregarNuevoCamino.m
    ├── calcularDistanciaTotal.m
    ├── generarRedMST.m
    ├── visualizarMST.m
    ├── solicitarParametrosSimulacion.m
    ├── simularEnrutamientoPaquetes.m
    └── animarRuta.m
```

## Script principal: `simulacion.m`

Version definitiva del TFG (ultima modificacion original: **13/09/2023** en `programas/simulacion.m`). Refactorizada para usar `utils/` y corregir el bug de Dijkstra.

1. Genera un grafo aleatorio simetrico y lo dibuja con layout de fuerzas.
2. Calcula y muestra la **cantidad de rutas posibles** por destino.
3. Simula el enrutamiento de paquetes con Dijkstra y rutas alternativas.

### Alternativa: `entrega.m`

Usa topologia **MST** (arbol de expansion minimo) en lugar de grafo aleatorio. Util para la parte de generacion de red del TFG, pero no es la ultima version que desarrollaste en `programas/`.

## Descripción de cada script


| Script | Descripción |
|--------|-------------|
| **`simulacion.m`** | Version definitiva: grafo simetrico + rutas posibles + enrutamiento |
| **`entrega.m`** | Simulacion con topologia MST |
| **`spanningtree.m`** | Solo topologia MST (sin paquetes) |
| **`spanningtreerutadist.m`** | Como `entrega.m` + distancia euclidiana por ruta |
| **`tfg.m`** | Prototipo inicial: Dijkstra sobre grafo 10x10 aleatorio |
| **`arreglo2.m`** | Enrutamiento sobre grafo binario aleatorio |
| **`graficacion.m`** | Grafo simetrico + animacion de la ultima ruta |
| **`graficacion1.m`** | Anima cada ruta encontrada |
| **`generar_arbol_aleatorio.m`** | Dibuja un arbol con padres aleatorios |
| **`prueba.m`** | Grafo dirigido jerarquico (experimental) |
| **`spanningtreeconexion.m`** | Como `prueba.m`, validando caminos existentes |


## Funciones compartidas (`utils/`)


| Función                         | Uso                                           |
| ------------------------------- | --------------------------------------------- |
| `dijkstraShortestPath`          | Algoritmo de Dijkstra (ruta y distancia)      |
| `generarRedMST`                 | Coordenadas aleatorias + MST + nodos aislados |
| `visualizarMST`                 | Dibuja el árbol con etiquetas                 |
| `solicitarParametrosSimulacion` | Entrada interactiva de parámetros             |
| `simularEnrutamientoPaquetes`   | Bucle principal de reparto de paquetes        |
| `eliminarRutaAnterior`          | Quita aristas de rutas saturadas              |
| `agregarNuevoCamino`            | Registra ruta y número de paquetes            |
| `calcularDistanciaTotal`        | Suma pesos de una ruta                        |
| `animarRuta`                    | Animación sobre layout de fuerzas             |


Los scripts añaden `utils/` al path automáticamente con `addpath`.

## Modelo de simulación


| Parámetro                        | Significado                     |
| -------------------------------- | ------------------------------- |
| `flujoMaximo`                    | Capacidad máxima por nodo       |
| `nodoEntrada`                    | Origen de los paquetes          |
| `nodosSalida` / `energiasSalida` | Destinos y cantidad a enviar    |
| `tamanoPaquete`                  | Tamaño unitario de cada paquete |


**Lógica:** la energía se divide en paquetes; si supera `flujoMaximo`, se calculan rutas alternativas eliminando aristas de rutas previas.

## Evolución del código

```
tfg.m → arreglo2.m → graficacion.m → simulacion.m (definitiva)
              ↓
       spanningtree.m → entrega.m → spanningtreerutadist.m

prueba.m → spanningtreeconexion.m
```

## Comparacion con `programas/simulacion.m`

| Aspecto | `programas/simulacion.m` | `entregas/simulacion.m` |
|---------|--------------------------|-------------------------|
| Fecha original | 13/09/2023 | Refactorizada 2026 |
| Topologia | Grafo aleatorio simetrico | Igual |
| Rutas posibles | Calcula `numRutasMax` | Igual |
| Dijkstra | Local (con bug de bucle) | `utils/` (corregido) |
| Animacion | No | No (ver `graficacion.m`) |
| MST | No | No (ver `entrega.m`) |

`entrega.m` sigue en el repo como variante con MST, pero **no** es la ultima version que trabajaste en `programas/`.

## Pruebas (sin ejecutar los scripts interactivos)

### Sin MATLAB (Python)

```bash
python tests/validar_proyecto.py
```

Comprueba referencias entre archivos y la lógica de Dijkstra, rutas y simulación de paquetes.

### Con MATLAB

```matlab
cd('D:\yo\uni\TFG\entregas')
run('tests/run_tests.m')
```

Los scripts con `input()` (`entrega`, `tfg`, etc.) requieren ejecución manual en la consola de MATLAB.

## Licencia

[MIT](LICENSE) — Copyright (c) 2023-2026 Manuel Perez