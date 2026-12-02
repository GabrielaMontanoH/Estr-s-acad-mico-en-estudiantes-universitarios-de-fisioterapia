# Análisis descriptivo: Estrés académico en estudiantes de fisioterapia
# Fuente de referencia: Revista Horizontes, Vol. 9, Nro. 36 (2025), Diaz A. y Chero S. (n = 204)

library(dplyr)
library(ggplot2)

# 1. Importar base tabulada
ruta_datos <- "datos/tablas_extraidas_horizontes.csv"
datos_horizontes <- read.csv(ruta_datos, stringsAsFactors = FALSE)

# 2. Verificar totales por tabla (Tablas 1 a 4: n = 204)
resumen_frecuencias <- datos_horizontes %>%
  filter(!is.na(frecuencia)) %>%
  group_by(tabla) %>%
  summarise(
    total_frecuencia = sum(frecuencia),
    suma_porcentaje = sum(porcentaje),
    .groups = "drop"
  )

print(resumen_frecuencias)

# 3. Filtrar Tabla 1 (Estrés académico general) y generar gráfico de barras
tabla1 <- datos_horizontes %>%
  filter(tabla == "Tabla 1 - Estres academico") %>%
  mutate(categoria = factor(categoria, levels = c("Estres leve", "Estres moderado", "Estres severo")))

grafico_t1 <- ggplot(tabla1, aes(x = categoria, y = porcentaje, fill = categoria)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = paste0(porcentaje, "% (n=", frecuencia, ")")), vjust = -0.4, size = 3.5) +
  labs(
    title = "Niveles de estrés académico en estudiantes de fisioterapia",
    subtitle = "Fuente: Diaz y Chero (2025), Revista Horizontes (n = 204)",
    x = "Nivel de estrés académico",
    y = "Porcentaje (%)"
  ) +
  ylim(0, 90) +
  theme_minimal()

# Guardar gráfico en la carpeta graficos/
dir.create("graficos", showWarnings = FALSE)
ggsave("graficos/tabla1_estres_academico.png", plot = grafico_t1, width = 7, height = 4.5, dpi = 300)
