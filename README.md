# Replicación óptima de archivos en servidores

> ⚠️ Estado: ***FINALIZADO*** Versión académica

Programación dinámica en Haskell y Python que elige en qué servidores copiar un archivo con el menor costo total.

## El problema

El ejercicio 12 de programación dinámica, que cada estudiante de Teoría de la Programación expuso en clase, pide replicar un archivo en una fila de `n` servidores. Poner una copia en el servidor `i` cuesta `c[i]`; un servidor sin copia busca hacia adelante hasta encontrar una, y paga la distancia recorrida. El último servidor siempre tiene copia. Se busca un algoritmo de tiempo polinomial que minimice la suma de los costos de colocación y de acceso. La presentación de la exposición está en [docs/presentacion_ejercicio_12.pdf](docs/presentacion_ejercicio_12.pdf).

## La propuesta

Las copias parten la fila en tramos: cada tramo termina en un servidor con copia, que atiende a los servidores anteriores del tramo. `dp[i]` guarda el costo mínimo de los primeros `i` servidores, probando todos los inicios posibles del último tramo.

- **Costo de un tramo** `j..i`: la colocación en el servidor `i` más los accesos `1 + 2 + … + (i - j)`, que suman `(i - j)(i - j + 1) / 2`.
- **Recurrencia:** `dp[i] = min(dp[j - 1] + c[i] + (i - j)(i - j + 1) / 2)` para `j` de 1 a `i`, con `dp[0] = 0`.
- **Dos versiones:** la misma recurrencia en Python, con un arreglo, y en Haskell, con una lista definida en términos de sí misma.

## Tecnologías

![Haskell](https://img.shields.io/badge/Haskell-5D4F85?style=flat-square&logo=haskell&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)

## Estructura del proyecto

```
📦 Minimizacion-costos-replicacion-TPRO
 ┣ 📂 docs/
 ┃ ┗ 📕 presentacion_ejercicio_12.pdf   # Presentación de la exposición
 ┣ 📜 12.hs          # Solución en Haskell
 ┣ 📜 12.py          # Solución en Python
 ┣ ⚙️ .gitignore     # Archivos que git ignora
 ┣ 📄 LICENSE        # Licencia MIT
 ┗ 📄 README.md      # Este archivo
```

El historial muestra la presentación de la exposición, la solución entregada y, aparte, la corrección del 2026-12-19, que mueve la copia de cada tramo a su último servidor.

## Requisitos

- Python 3, sin dependencias externas.
- GHC, para la versión en Haskell.

Probado con Python 3.14 en Windows 11, el 2026-12-19. La versión en Haskell no se ejecutó.

## Ejecución

```bash
git clone https://github.com/JuanGuayazanC/Minimizacion-costos-replicacion-TPRO.git
cd Minimizacion-costos-replicacion-TPRO
python 12.py
runghc 12.hs
```

## Cómo se usa

Cada archivo imprime el costo mínimo para los costos de colocación `[4, 23, 43, 56, 75]`, escritos en el código:

```text
85
```

El mínimo pone copias en los servidores 1 y 5: colocarlas cuesta 4 + 75 y los servidores 2, 3 y 4 acceden con costos 3, 2 y 1.

## Pruebas

Este repositorio no tiene pruebas automatizadas.

## Estado y limitaciones conocidas

- La versión entregada cobraba la colocación en el primer servidor de cada tramo y no en el último, y daba un costo menor al real: con `[8, 6, 10, 29]` devolvía 14 en vez de 35. Está corregida en el commit del 2026-12-19.
- Calcula el costo mínimo, pero no dice en qué servidores van las copias, aunque el enunciado pide la configuración.
- Los costos están escritos en el código: para otro caso hay que editar la lista.
- La versión en Haskell indexa listas con `!!`, así que tarda O(n³) en vez de O(n²).

## Autores

RAÚL ALFREDO CHAPARRO AGUILAR  
* [JUAN SEBASTIÁN GUAYAZÁN CLAVIJO](https://github.com/JuanGuayazanC)

Teoría de la Programación (TPRO-1 LEC)  
Decanatura de Ingeniería de Sistemas (ISIS) → Centro de Estudios de Fundamentos de Computación  
Ingeniería de Sistemas e Ingeniería Estadística  
Escuela Colombiana de Ingeniería Julio Garavito  
2024-2

## Estadísticas del repositorio

![Tamaño del código](https://img.shields.io/github/languages/code-size/JuanGuayazanC/Minimizacion-costos-replicacion-TPRO?style=flat-square&label=tama%C3%B1o%20del%20c%C3%B3digo)

## Licencia

El código se distribuye bajo la licencia MIT. Ver [LICENSE](LICENSE).
