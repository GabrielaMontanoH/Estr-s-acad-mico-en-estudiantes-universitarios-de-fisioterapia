# Ficha metodológica y diccionario de variables

## 1. Referencia bibliográfica
- **Autores:** Diaz, A. y Chero, S.
- **Año:** 2025 (enero–marzo)
- **Título:** Estrés académico en estudiantes universitarios de fisioterapia
- **Revista:** *Horizontes. Revista de Investigación en Ciencias de la Educación*, Vol. 9, Nro. 36, p. 215
- **ISSN:** 2616-7964 / ISSN-L: 2616-7964

## 2. Población y muestra
- **Población de estudio:** Estudiantes universitarios de la carrera de Fisioterapia.
- **Tamaño de muestra ($n$):** 204 estudiantes encuestados.

## 3. Dimensiones evaluadas
1. **Estrés académico general (Tabla 1):** Clasificado en tres niveles ordinales (leve, moderado y severo).
2. **Dimensión estresores (Tablas 2 y 5):** Nivel general de exposición a estresores e incidencia porcentual de 7 factores académicos específicos.
3. **Dimensión síntomas o reacciones (Tablas 3 y 6):** Nivel general de sintomatología y desglose porcentual en reacciones físicas (6 ítems), psicológicas (5 ítems) y comportamentales (4 ítems).
4. **Dimensión estrategias de afrontamiento (Tablas 4 y 7):** Nivel general de afrontamiento y frecuencia porcentual de 7 estrategias utilizadas por los estudiantes.

## 4. Diccionario de variables (`datos/tablas_extraidas_horizontes.csv`)

| Variable | Tipo | Descripción | Valores / Categorías |
| :--- | :--- | :--- | :--- |
| `tabla` | Categórica nominal | Identificador de la tabla de origen en el artículo | `Tabla 1` a `Tabla 7` |
| `categoria` | Categórica | Nivel de estrés, estresor, tipo de reacción o estrategia | Niveles (`Leve`, `Moderado`, `Severo`) o ítems específicos |
| `subcategoria` | Categórica nominal | Síntoma específico dentro de la Tabla 6 (`NA` en el resto) | 15 síntomas físicos, psicológicos y comportamentales |
| `frecuencia` | Numérica discreta | Frecuencia absoluta ($f$) reportada en Tablas 1–4 (`NA` en Tablas 5–7) | Enteros entre `3` y `166` ($N = 204$) |
| `porcentaje` | Numérica continua | Porcentaje reportado en cada tabla del estudio | Valores entre `1.5` y `81.4` |
| `porcentaje_valido` | Numérica continua | Porcentaje válido reportado en Tablas 1–4 (`NA` en Tablas 5–7) | Valores entre `1.5` y `81.4` |
| `porcentaje_acumulado` | Numérica continua | Porcentaje acumulado reportado en Tablas 1–4 (`NA` en Tablas 5–7) | Valores hasta `100.0` |

## 5. Observaciones técnicas del documento fuente
- En las **Tablas 1 a 4**, el artículo reporta frecuencias absolutas ($n = 204$), porcentajes, porcentajes válidos y porcentajes acumulados.
- En las **Tablas 5, 6 y 7**, el estudio reporta únicamente el porcentaje de respuesta por ítem (sin columna de frecuencia absoluta), por lo que dichos campos se codificaron como `NA` en el archivo CSV.
- Se respetó la denominación literal de todos los ítems publicados en el artículo original (incluyendo el título de la Tabla 6 y los ítems de la Tabla 7).
- 
