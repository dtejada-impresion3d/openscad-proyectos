<!-- AUTO:INICIO - no editar a mano, lo genera scripts/generar_indice.py -->
# Contador de puntos con atril para carta

Atril para una carta USA (56 × 87 mm) enfundada con dos contadores de dos cifras (objetivo y puntos actuales) de ruedas decagonales con clic en cada número, pensado para que el resto de jugadores vea la puntuación.

![Contador de puntos con atril para carta](imagenes/contador-carta-atril.png)

| | |
|---|---|
| **Categoría** | Juegos de mesa |
| **Estado** | Probado |
| **Material** | PLA |
| **Etiquetas** | juego de mesa, contador, puntuación, carta, atril, ruedas |

## Parámetros

### Pieza

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `pieza` | `"conjunto"` | `conjunto` = Conjunto montado<br>`kit` = Todas las piezas para imprimir<br>`base` = Base con atril<br>`rueda` = Una rueda<br>`ruedas` = Cuatro ruedas<br>`eje` = Eje<br>`visera` = Visera<br>`corte` = Corte por una rueda | Qué se muestra o exporta |
| `mostrar` | `[2, 0, 0, 7]` | — | Dígitos mostrados en la vista de conjunto (objetivo y puntos) |

### Carta

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `carta_ancho` | `56` | 40 – 80 (paso 0.5) | Ancho de la carta sin funda (mm) |
| `carta_alto` | `87` | 60 – 130 (paso 0.5) | Alto de la carta sin funda (mm) |
| `extra_funda_ancho` | `3` | 0 – 6 (paso 0.5) | Lo que añade la funda al ancho (mm) |
| `extra_funda_alto` | `5` | 0 – 8 (paso 0.5) | Lo que añade la funda al alto (mm) |
| `holgura_carta` | `1` | 0 – 3 (paso 0.1) | Holgura total de la carta en la ranura (mm) |
| `ranura_grosor` | `1.5` | 0.8 – 3 (paso 0.1) | Grosor de la ranura de la carta (mm) |
| `carta_asoma` | `8` | 0 – 30 (paso 1) | Cuánto sobresale la carta por arriba, para sacarla (mm) |

### Ruedas

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `cara` | `10` | 8 – 16 (paso 0.5) | Largo de cada cara del decágono = altura visible del dígito (mm) |
| `ancho_rueda` | `10` | 8 – 16 (paso 0.5) | Ancho de cada rueda (mm) |
| `tam_digito` | `7` | 4 – 12 (paso 0.5) | Tamaño del texto de los dígitos |
| `prof_digito` | `0.8` | 0.4 – 1.5 (paso 0.1) | Profundidad del grabado de los dígitos (mm) |
| `fuente` | `"Liberation Sans:style=Bold"` | — | Fuente de dígitos y etiquetas |
| `holgura_lateral` | `0.4` | 0.2 – 1 (paso 0.05) | Holgura entre cada rueda y sus paredes laterales (mm) |
| `hueco_frontal` | `1.2` | 0.9 – 3 (paso 0.1) | Hueco entre la cara plana delantera y la pared frontal (mm) |

### Eje

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `eje_d` | `5` | 3 – 8 (paso 0.5) | Diámetro del eje impreso (mm) |
| `holgura_rueda` | `0.5` | 0.2 – 1 (paso 0.05) | Holgura diametral rueda-eje (mm) |
| `holgura_eje_pared` | `0.3` | 0.1 – 0.8 (paso 0.05) | Holgura diametral eje-paredes (mm) |
| `ajuste_eje_final` | `0.05` | -0.2 – 0.4 (paso 0.05) | Holgura en la pared derecha, donde el eje queda apretado (mm) |
| `cabeza_d` | `9` | 6 – 14 (paso 0.5) | Diámetro de la cabeza del eje (mm) |
| `cabeza_l` | `1.6` | 1 – 3 (paso 0.1) | Grosor de la cabeza del eje (mm) |
| `eje_plano` | `0.4` | 0 – 1 (paso 0.1) | Plano inferior del eje para imprimirlo tumbado (mm) |

### Retén elástico

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `reten_grosor` | `1.2` | 0.8 – 2 (paso 0.1) | Grosor de la lámina del retén: más grueso = clic más duro (mm) |
| `reten_precarga` | `0.3` | 0 – 0.8 (paso 0.05) | Presión del diente sobre la cara plana de la rueda (mm) |
| `diente_r` | `1.5` | 0.8 – 3 (paso 0.1) | Radio del diente del retén (mm) |
| `reten_hueco_lateral` | `0.8` | 0.4 – 2 (paso 0.1) | Holgura del retén respecto a los separadores (mm) |
| `reten_hueco` | `2.5` | 1.5 – 5 (paso 0.1) | Espacio libre detrás del retén para flexar (mm) |

### Caja y atril

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `suelo` | `2` | 1.2 – 4 (paso 0.2) | Grosor del suelo (mm) |
| `pared_frontal` | `2` | 1.2 – 4 (paso 0.2) | Grosor de la pared frontal (mm) |
| `separador` | `2.4` | 1.6 – 4 (paso 0.2) | Grosor de los separadores entre ruedas (mm) |
| `divisor` | `6` | 2 – 15 (paso 0.5) | Separación entre los dos contadores (mm) |
| `inclinacion` | `15` | 0 – 30 (paso 1) | Inclinación del atril respecto a la vertical (grados) |
| `panel_marco` | `1.6` | 1 – 3 (paso 0.1) | Grosor del marco delantero del atril (mm) |
| `panel_fondo` | `2` | 1.2 – 4 (paso 0.1) | Grosor del fondo del atril (mm) |
| `margen_ventana` | `3` | 1 – 8 (paso 0.5) | Margen del marco alrededor de la ventana de la carta (mm) |
| `pie` | `45` | 20 – 80 (paso 1) | Pie trasero para la estabilidad (mm) |
| `radio_base` | `4` | 0.5 – 10 (paso 0.5) | Radio de las esquinas de la base (mm) |

### Visera

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `visera_grosor` | `1.6` | 1 – 3 (paso 0.1) | Grosor de la visera que tapa la parte superior de las ruedas (mm) |
| `altura_trasera` | `4` | 0 – 10 (paso 0.5) | Altura de los separadores detrás de la visera, sobre el eje (mm) |
| `espiga_d` | `3` | 2 – 5 (paso 0.5) | Diámetro de las espigas de la visera (mm) |
| `espiga_l` | `3.5` | 2 – 6 (paso 0.5) | Largo de las espigas de la visera (mm) |
| `holgura_espiga` | `0.25` | 0 – 0.6 (paso 0.05) | Holgura diametral de las espigas (mm) |

### Etiquetas

| Parámetro | Por defecto | Rango / opciones | Descripción |
|---|---|---|---|
| `etiquetas` | `["OBJETIVO", "PUNTOS"]` | — | Textos grabados bajo cada contador |
| `tam_etiqueta` | `3.6` | 2 – 6 (paso 0.1) | Tamaño del texto de las etiquetas |
| `prof_etiqueta` | `0.6` | 0.3 – 1.2 (paso 0.1) | Profundidad del grabado de las etiquetas (mm) |

## Imágenes

**Corte** — `-D pieza="corte" --camera=0,0,0,70,0,270,300`

![Corte](imagenes/contador-carta-atril-corte.png)

**Impreso**

![Impreso](imagenes/contador-carta-atril-impreso.jpg)

**Piezas** — `-D pieza="kit"`

![Piezas](imagenes/contador-carta-atril-piezas.png)

## Cómo usarlo

1. Abre `contador-carta-atril.scad` en OpenSCAD.
2. Ventana → **Customizer** para cambiar los parámetros con controles.
3. F6 para renderizar y F7 para exportar el STL.

Desde la línea de comandos:

```bash
openscad -o contador-carta-atril.stl contador-carta-atril.scad
```

## Archivos

- [`contador-carta-atril-base.stl`](contador-carta-atril-base.stl)
- [`contador-carta-atril-eje.stl`](contador-carta-atril-eje.stl)
- [`contador-carta-atril-rueda.stl`](contador-carta-atril-rueda.stl)
- [`contador-carta-atril-visera.stl`](contador-carta-atril-visera.stl)
<!-- AUTO:FIN -->

## Notas

### Piezas e impresión

| Pieza | Cantidad | Orientación | STL |
|---|:---:|---|---|
| Base con atril | 1 | De pie, tal cual sale | `contador-carta-atril-base.stl` |
| Rueda | 4 | Tumbada sobre una cara lateral (eje vertical) | `contador-carta-atril-rueda.stl` |
| Eje | 1 | Tumbado sobre su cara plana | `contador-carta-atril-eje.stl` |
| Visera | 1 | Boca abajo, espigas hacia arriba | `contador-carta-atril-visera.stl` |

Todo se imprime sin soportes. Con `pieza = "kit"` se ven todas las piezas colocadas.

### Montaje

1. Meter las 4 ruedas desde arriba, con una cara plana mirando al frente.
2. Pasar el eje por el lateral izquierdo hasta que la cabeza quede en su rebaje.
3. Encajar la visera en sus espigas (unas gotas de pegamento si queda suelta).

Las ruedas se giran con el dedo por detrás de la visera: empujar hacia delante suma 1.
La visera tapa la parte superior de las ruedas para que el resto de jugadores solo vea el
número de la ventana.

### Cómo funciona

- Ruedas decagonales con los dígitos grabados; cada cara se ve por una ventana del frontal.
- Detrás de cada rueda hay una lámina flexible impresa con un diente que aprieta la cara
  plana trasera: cada número queda fijo con un clic.
- El eje es una pieza impresa aparte: con la rueda impresa de lado, unos pivotes integrados
  necesitarían soportes.

### Ajustes si algo no va fino

- Clic demasiado duro o blando: `reten_grosor` y `reten_precarga`.
- Rueda dura en el eje: subir `holgura_rueda`.
- Eje suelto en la pared derecha: subir `ajuste_eje_final`.

### Impresiones probadas

- Impreso en PLA con los valores por defecto (base negra, ruedas en rojo y verde para
  distinguir objetivo y puntos). Funciona con cartas de 56 × 87 enfundadas.
