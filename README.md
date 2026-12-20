# Modelo Cox-Ingersoll-Ross (CIR): simulación e inferencia

Simulamos y estimamos el modelo de tasas de interés CIR en R, y lo aplicamos a la tasa de eurodólares a un mes de 1984 a 1998.

```math
dX_t = (\theta_1 - \theta_2 X_t)\,dt + \theta_3\sqrt{X_t}\,dW_t
```

Proyecto final de Simulación Estocástica · Facultad de Ciencias, UNAM · 2026 · Equipo *MCMC – Muestreo Con Miedo Constante*

📄 **[Reporte completo (PDF, 18 páginas)](Cox-Ingersoll-Ross_CIR.pdf)**

![Serie real del eurodólar y tres trayectorias simuladas con los parámetros estimados](figs/serie-real-vs-simuladas.png)

## Qué hicimos

1. **Teoría.** Derivamos la densidad de transición (una chi-cuadrada no central escalada), los momentos condicionales, la autocorrelación y la distribución estacionaria Gamma a partir de la ecuación de Fokker-Planck.
2. **Simulación.** Implementamos tres métodos: el exacto (con la chi-cuadrada no central), Euler-Maruyama y Milstein. Los validamos contra la teoría con 2,000 trayectorias por método, comparando medias, varianzas y densidades, y con pruebas de Kolmogorov-Smirnov.
3. **Estimación.** Programamos la máxima verosimilitud con la densidad de transición exacta y la optimizamos con L-BFGS-B desde cuatro puntos iniciales. Para comprobarla, la aplicamos a 30 trayectorias simuladas con parámetros conocidos.
4. **Aplicación.** Estimamos el modelo con la tasa de eurodólares de FRED, simulamos trayectorias con los parámetros estimados e hicimos un pronóstico fuera de muestra con una partición 80/20.

## Resultados

- **Los tres métodos reproducen la distribución teórica:** ninguna prueba de Kolmogorov-Smirnov rechaza al 5% (p-valores entre 0.06 y 0.92).
- **La volatilidad se estima mucho mejor que la deriva:** con datos simulados, el RMSE de θ₃ fue de 0.003, contra 0.06 para θ₁ y 0.75 para θ₂.
- **Eurodólar, 1984–1998:** el nivel de largo plazo estimado es 5.27%, la vida media es de 2.6 años y se cumple la condición de Feller (2θ₁/θ₃² = 11.0).
- **Pronóstico de 1996–1998 (36 meses):** con el promedio de 10,000 trayectorias simuladas, el RMSE fue de 0.19 puntos porcentuales.

![Densidades empíricas de los tres métodos y densidad teórica](figs/densidades-condicionales.png)

*Densidades empíricas de los tres métodos y densidad teórica (línea negra punteada) en t = 2.5, 5 y 10.*

![Pronóstico del periodo de prueba](figs/pronostico-80-20.png)

*Serie real (negro) y pronóstico (rojo) desde diciembre de 1995.*

## Limitaciones

- θ₂ se estima con poca precisión (su error estándar es el 60% de la estimación), así que la vida media de 2.6 años es aproximada.
- El modelo usa parámetros constantes. Por eso elegimos 1984–1998, que deja fuera las tasas de más de 20% de 1980–1981 y las tasas casi en cero después de 2008.
- El error del pronóstico es chico en parte porque, al empezar el periodo de prueba, la tasa ya estaba cerca de su nivel de largo plazo.
- Estimamos los parámetros bajo la medida real P. Para valuar bonos se necesitarían bajo la medida neutral al riesgo Q.

## Cómo reproducirlo

1. Instala los paquetes de R (y LaTeX, si no lo tienes):
   ```r
   install.packages(c("tidyverse", "knitr", "kableExtra", "rmarkdown", "tinytex"))
   tinytex::install_tinytex()
   ```
2. Desde la carpeta del repositorio, descarga los datos:
   ```r
   source("base_de_datos/descargar_DED1.R")
   ```
3. Abre `Cox-Ingersoll-Ross_CIR.Rmd` en RStudio y presiona **Knit**. Genera el PDF con XeLaTeX y puede tardar unos minutos por las simulaciones.

## Estructura

```
├── Cox-Ingersoll-Ross_CIR.Rmd   reporte con todo el código
├── Cox-Ingersoll-Ross_CIR.pdf   reporte final
├── base_de_datos/
│   └── descargar_DED1.R         descarga la serie DED1 de FRED
└── figs/                        gráficas de este README
```

## Datos

Serie DED1 (depósitos en eurodólares a un mes): Board of Governors of the Federal Reserve System (US), *H.15 Selected Interest Rates*, obtenida de FRED, Federal Reserve Bank of St. Louis.

## Referencias

- Cox, J. C., Ingersoll, J. E. y Ross, S. A. (1985). A theory of the term structure of interest rates. *Econometrica*, 53(2), 385–407.
- Brigo, D. y Mercurio, F. (2007). *Interest Rate Models: Theory and Practice* (2.ª ed.). Springer.
- Iacus, S. M. (2008). *Simulation and Inference for Stochastic Differential Equations: With R Examples*. Springer.
- Asmussen, S. y Glynn, P. W. (2007). *Stochastic Simulation: Algorithms and Analysis*. Springer.
