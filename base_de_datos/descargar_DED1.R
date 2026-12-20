# Descarga la serie DED1 (depósitos en eurodólares a un mes, datos diarios en % anual)
#
# Fuente: Board of Governors of the Federal Reserve System (US), H.15 Selected Interest Rates,
# obtenida de FRED, Federal Reserve Bank of St. Louis. La serie se descontinuó en octubre de 2016.
#
# Uso: desde la carpeta principal del repositorio, ejecuta
#   source("base_de_datos/descargar_DED1.R")

url = "https://fred.stlouisfed.org/graph/fredgraph.csv?id=DED1"

carpeta = if (dir.exists("base_de_datos")) "base_de_datos" else "."

destino = file.path(carpeta, "DED1.csv")

download.file(url, destino, mode = "wb")

message("Datos guardados en: ", normalizePath(destino))
