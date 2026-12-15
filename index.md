Análisis de las comunidades de insectos
================
Álvaro Morillo, Pablo Luque, David Clapés
2026-12-15

- [1 Introducción](#1-introducción)
- [2 Hipótesis y objetivos](#2-hipótesis-y-objetivos)
- [3 Metodología](#3-metodología)
  - [3.1 Análisis de la abundancia de
    especies](#31-análisis-de-la-abundancia-de-especies)
  - [3.2 Análisis de la Riqueza de
    especies](#32-análisis-de-la-riqueza-de-especies)
  - [3.3 Análisis de los órdenes (*Lepidoptera* y
    *Coleoptera*)](#33-análisis-de-los-órdenes-lepidoptera-y-coleoptera)
  - [3.4 Familias más abundantes](#34-familias-más-abundantes)
  - [3.5 Relación entre esfuerzo de muestreo y
    registros](#35-relación-entre-esfuerzo-de-muestreo-y-registros)
- [4 Conclusión](#4-conclusión)
- [5 Bibliografía](#5-bibliografía)

<img src="Insect%20Light%20Trap_files/Logo_UCO.png"
style="width:15.0%" />
<img src="Insect%20Light%20Trap_files/Grado_de_Biología.png"
style="width:15.0%" />

``` css
body {background-color: #F0FFF0}
```

<style type="text/css">
body {background-color: #F0FFF0}
</style>

# 1 Introducción

Los **insectos** son una clase (*Insecta*) del filo artrópodos con
ciertas características en común, como un par de antenas y tres pares de
patas. Es el grupo con más especies descritas actualmente, con
aproximadamente **un millón de especies**, aunque se cree que pueden
haber de diez a veinte millones de especies en la Tierra. Según la
[UNEP](https://www.unep.org/es) (United Nations Environment Programme)
<span style="color:red">más de un 45% de las especies están en peligro
de extinción por el cambio climático</span>, especialmente grupos como
lepidópteros y coleópteros, y en este análisis de datos veremos cómo
afecta este aumento de temperatura a unas poblaciones de estos insectos
en Copenhagen.

Todos los datos provienen de este artículo: ([Thomsen et al.
2015](#ref-thomsen2015a))

En este informe se pretenden analizar cambios presentados en la
**riqueza** de especies y **abundancia** de individuos. También se busca
predecir qué orden logrará adaptarse mejor a las condiciones de
**temperatura** a las que se expondrán los insectos con el cambio
climático. Por último, se determinará la **familia** con mayor
abundancia de individuos al inicio del muestreo (1992) y al final (2009)
pudiendo así comparar resultados. Para ello se utilizaron trampas de luz
de Robinson.

<img
src="Insect%20Light%20Trap_files/Robinson_trap_Ellyn-edited-scaled.jpeg"
style="width:50.0%" />

Utilizamos un conjunto de datos para el cuál se fueron realizando
observaciones durante 17 años. Este conjunto de datos viene dispuesto en
forma de tabla con 7 columnas y hasta 44088 filas, para el cuál
seleccionamos las columnas de orden, familia, especie, año e individuos.

Para conocer el número de columnas y filas de la base de datos,
utilizamos `ncol(Datos)` y `nrow(Datos)`, respectivamente.

| order | family | name | year | date1 | date2 | individuals |
|:---|:---|:---|---:|:---|:---|---:|
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1994 | 8/12/94 | 8/21/94 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1994 | 8/22/94 | 8/25/94 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1996 | 7/24/96 | 7/25/96 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1998 | 7/13/98 | 7/19/98 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1999 | 8/9/99 | 8/10/99 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 1999 | 8/30/99 | 8/31/99 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 2000 | 7/28/00 | 7/30/00 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 2003 | 8/19/03 | 8/28/03 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 2004 | 7/26/04 | 7/27/04 | 1 |
| LEPIDOPTERA | ACROLEPIIDAE | Acrolepiopsis assectella Zell. | 2006 | 7/14/06 | 7/20/06 | 1 |

Tabla 1.Primeras 10 filas de la base de datos

# 2 Hipótesis y objetivos

<span style="font-size:25px;">¿La comunidad de insectos cambiará con el
tiempo?</span>

- La abundancia y riqueza de insectos no cambiará de forma significativa
  con el tiempo (**H0**)
- La abundancia y riqueza de insectos cambiará de forma significativa
  con el tiempo (**H1**)

<span style="font-size:25px;">¿Cuál se verá menos perjudicado por el
aumento de temperatura, coleópteros o lepidópteros?</span>

- Los lepidópteros no se verán significativamente más afectados que los
  coleópteros (**H0**)
- Los lepidópteros se verán significativamente más afectados que los
  coleópteros (**H1**)

<span style="font-size:25px;">¿Cómo influye el esfuerzo de muestreo en
la cantidad de registros por año?</span>

Además, se determinarán las familias con mayor cantidad de registros en
los 17 años de muestreos.

# 3 Metodología

## 3.1 Análisis de la abundancia de especies

Para obtener la abundancia anual de todos los insectos, usamos los
siguientes bloques de código:

``` r
Datos_sp_año <- Datos %>%
  select("order", "family","name", "year", "individuals") %>%
  group_by(year)
```

``` r
datos_año_individuos <- Datos_sp_año %>% select("year", "individuals")

abundancia <- datos_año_individuos %>% 
  group_by(year) %>% 
  summarize(total_individuos = sum(individuals, na.rm=TRUE))

kable(head(abundancia,6), align="c", caption="Tabla 2. Número de individuos por año")
```

| year | total_individuos |
|:----:|:----------------:|
| 1992 |       7399       |
| 1993 |       6222       |
| 1994 |       9770       |
| 1995 |      17904       |
| 1996 |      10788       |
| 1997 |      17962       |

Tabla 2. Número de individuos por año

<!--La inteligencia artificial nos ayudó con este chunck-->

Representamos gráficamente los resultados obtenidos de esta tabla:

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-5-1.png" alt="Figura 1. Número de individuos por año"  />
<p class="caption">

Figura 1. Número de individuos por año
</p>

</div>

Observamos como la abundancia de individuos **aumenta ligeramente** con
el tiempo tal y cómo nos indica la línea de tendencia. El año con menor
número de registros fue 1993, mientras que el año con mayor número de
individuos fue 2006.

Calculamos el **p-valor** de la relación entre años y número de
individuos. Lo vamos a hacer mediante un lm con dos variables
cuantitativas, una es “year” y otra es “total_individuos”, por la
naturaleza de estas variables efectuamos un modelo lineal.

Calculamos su coeficiente de correlación:

    ## 
    ## Call:
    ## lm(formula = year ~ total_individuos, data = abundancia)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -7.0606 -4.1018 -0.2035  1.9750  9.2808 
    ## 
    ## Coefficients:
    ##                   Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)      1.995e+03  3.020e+00 660.483   <2e-16 ***
    ## total_individuos 3.993e-04  1.993e-04   2.004   0.0623 .  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 4.92 on 16 degrees of freedom
    ## Multiple R-squared:  0.2006, Adjusted R-squared:  0.1507 
    ## F-statistic: 4.015 on 1 and 16 DF,  p-value: 0.06232

El p-valor obtenido (mayor a 0.05) nos obliga a **aceptar la hipótesis
nula**, indicando que la relación entre el número de individuos y los
años **NO es significativa**, probablemente debido a las altas
fluctuaciones en los registros entre años.

## 3.2 Análisis de la Riqueza de especies

Para obtener la riqueza de especies anual usamos los siguientes bloques
de código:

``` r
Prueba_riq <- Datos_año %>%
  select(name, year)
```

``` r
riq <- Prueba_riq %>%
  group_by(year) %>% 
  count(name)
```

``` r
riq2 <- riq %>% 
  select(year, name) %>%
  mutate(as.factor(year))
```

``` r
riq_fin <- riq2 %>% 
  group_by(year) %>% 
  count(as.factor(year))
```

Se analiza el número de especies (riqueza) en cada año. Estas las
representamos en una tabla como la anterior.

| year |  n  |
|:----:|:---:|
| 1992 | 480 |
| 1993 | 404 |
| 1994 | 584 |
| 1995 | 724 |
| 1996 | 548 |
| 1997 | 744 |

Tabla 3. Número de especies por año

Hacemos una gráfica que represente los datos obtenidos en la Tabla 3.

``` r
riq_final %>%
  ggplot(aes(x=year, y=n)) +
  geom_point(color = "black") +
  geom_line(color = "black", linewidth = 0.4, linetype = "dashed") + 
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(x="Años", y="Riqueza")
```

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-12-1.png" alt="Figura 2. Número de especies por año"  />
<p class="caption">

Figura 2. Número de especies por año
</p>

</div>

<!--La inteligencia artificial nos ayudó con este chunck-->

Los resultados obtenidos en esta gráfica también siguen una **tendencia
positiva** representada con la línea de tendencia. Al igual que con la
abundancia, 1993 fue el año con menor número de registros y 2006 el año
de mayor número de registros.

Calculamos el **p-valor** de la relación entre años y el número de
especies. Lo vamos a hacer con un lm con dos variables cuantitativas,
una es “year” y otra es “n”.

Calculamos su coeficiente de correlación:

    ## 
    ## Call:
    ## lm(formula = year ~ n, data = riq_final)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -7.7574 -2.6461 -0.4115  2.5729  9.4758 
    ## 
    ## Coefficients:
    ##              Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept) 1.986e+03  8.087e+00 245.587   <2e-16 ***
    ## n           2.293e-02  1.279e-02   1.793   0.0919 .  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 5.021 on 16 degrees of freedom
    ## Multiple R-squared:  0.1673, Adjusted R-squared:  0.1153 
    ## F-statistic: 3.215 on 1 and 16 DF,  p-value: 0.0919

Obtenemos un p-valor tanto en abundancia como riqueza mayor a 0.05 por
lo que se **acepta la hipótesis nula** “la abundancia y riqueza de
insectos no cambiará de forma significativa con el tiempo”.

## 3.3 Análisis de los órdenes (*Lepidoptera* y *Coleoptera*)

Analizamos el número de individuos de *Lepidoptera* y *Coleoptera* en
estos 17 años para observar si el cambio climático ha tenido efecto en
la abundancia de cada orden.

Nos quedamos solo con las observaciones de Lepidoptera. ya que primero
veremos el efecto del cambio climático en este grupo. Para ello usamos
el siguiente código:

``` r
Datos_lep <- Datos_order %>% 
  filter(order %in% c("LEPIDOPTERA"))
Datos_lep_year <- Datos_lep %>% 
  group_by(year) %>% 
  summarize(total_lepidop = sum(individuals, na.rm = TRUE))

#Este código sirve para obtener la suma de la abundancia real de individuos por año, y no el sumatorio de casos/observaciones. Para ello la inteligencia artificial nos fue de gran ayuda.
```

En esta gráfica vemos como la **tendencia aparentemente aumenta**,
aunque tendremos que hacer un modelo lineal para obtener el p-valor y
saber si realmente hay relación entre estas variables, y así saber si el
aumento de mariposas es realmente significativo con el tiempo

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-16-1.png" alt="Figura 3.Abundancia de Lepidopteros con los años"  />
<p class="caption">

Figura 3.Abundancia de Lepidopteros con los años
</p>

</div>

    ## 
    ## Call:
    ## lm(formula = year ~ total_lepidop, data = Datos_lep_year)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -6.9523 -4.5614  0.1055  2.2909  9.3880 
    ## 
    ## Coefficients:
    ##                Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)   1.996e+03  2.896e+00  689.18   <2e-16 ***
    ## total_lepidop 3.813e-04  2.179e-04    1.75   0.0992 .  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 5.041 on 16 degrees of freedom
    ## Multiple R-squared:  0.1607, Adjusted R-squared:  0.1082 
    ## F-statistic: 3.063 on 1 and 16 DF,  p-value: 0.09925

- Análisis de la abundancia de coleópteros:

Ahora haremos el mismo procedimiento pero con las observaciones de
*Coleoptera*, seleccionando las columnas de órden (filtrando para
obtener solo Coleoptera), individuos y años

Esta gráfica nos dice que aparentemente los coleópteros siguen una
**tendencia muy parecida** a los lepidópteros, aumentando con el tiempo,
sin embargo realizaremos otro modelo lineal para comprobar si la
relación es significativa y realmente están relacionadas las dos
variables

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-19-1.png" alt="Figura 4.Abundancia de Coleopteros con los años"  />
<p class="caption">

Figura 4.Abundancia de Coleopteros con los años
</p>

</div>

    ## 
    ## Call:
    ## lm(formula = year ~ total_coleop, data = Datos_coleop_year)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -5.7979 -4.0884 -0.9734  2.3593 10.2988 
    ## 
    ## Coefficients:
    ##               Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)  1.995e+03  2.723e+00 732.658   <2e-16 ***
    ## total_coleop 2.991e-03  1.322e-03   2.263   0.0379 *  
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 4.79 on 16 degrees of freedom
    ## Multiple R-squared:  0.2424, Adjusted R-squared:  0.1951 
    ## F-statistic:  5.12 on 1 and 16 DF,  p-value: 0.03792

El **p-valor de Lepidoptera es mayor a 0.05** por lo que NO existe una
relación significativa entre la abundancia de este orden y los años. Sin
embargo, para el orden Coleoptera si que se observa un **p-valor
inferior a 0.05** por lo que se podría aceptar la hipótesis nula “Los
lepidópteros no se verán significativamente más afectados que los
coleópteros” y señalar que son los coleópteros los que sí se ven
afectados por el cambio climático, en este caso, aumentando sus
poblaciones.

## 3.4 Familias más abundantes

Analizaremos los datos de cada familia y separaremos las 10 familias más
abundantes en cuanto a número de individuos.

|     family     | Abundancia_familias |
|:--------------:|:-------------------:|
|   CARABIDAE    |        12588        |
| COLEOPHORIDAE  |        4150         |
|  GEOMETRIDAE   |        8026         |
| GRACILLARIIDAE |        8375         |
|   NOCTUIDAE    |        60568        |
|  OECOPHORIDAE  |        6064         |
|   PYRALIDAE    |        20932        |
| STAPHYLINIDAE  |        8398         |
|  TORTRICIDAE   |        32209        |
| YPONOMEUTIDAE  |        63132        |

Tabla 4. Familias con mayor número de individuos

Realizamos un gráfico de barras para representar los datos obtenidos:

``` r
par(mar = c(5, 6, 4, 2))

barplot(rev(sum_family$Abundancia_familias), horiz = TRUE,
        names.arg = rev(sum_family$family),
        las = 1,
        cex.names = 0.7,
        main = "Familias más abundantes",
        col="skyblue",
        xlab = "Abundancia")
```

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-22-1.png" alt="Figura 5. Familias más abundantes"  />
<p class="caption">

Figura 5. Familias más abundantes
</p>

</div>

``` r
#Este chunck de código se basa en los apuntes de Ecoinformática de uno de los integrantes, nos ha sido de mucha ayuda para representar otro diagrama de barras de forma diferente
```

En esta gráfica obtenemos como familia más abundante
***Yponomeutidae***, del orden Lepidoptera. El gráfico de barras muestra
las 10 familias más abundantes en el tiempo transcurrido.

<figure>
<img src="Insect%20Light%20Trap_files/Yponomeuta%20cagnagella.jpg"
style="width:50.0%" alt="Yponomeuta cagnagella" />
<figcaption aria-hidden="true"><em>Yponomeuta
cagnagella</em></figcaption>
</figure>

## 3.5 Relación entre esfuerzo de muestreo y registros

Queremos correlacionar el numero de individuos registrados cada año con
el numero de dias totales en los que se puso la trampa. Para hacer esto
tenemos que restar las columnas de las fechas

``` r
Datos_dias <- Datos %>%
  select(year, date1, date2, individuals)
```

``` r
Datos_dias_1 <- Datos_dias %>%
  mutate(
    date1 = as.Date(date1, format = "%m/%d/%Y"),
    date2 = as.Date(date2, format = "%m/%d/%Y"),
    diferencia_dias = as.numeric(date2 - date1)
  )
```

``` r
Datos_dias_cor <- Datos_dias_1 %>%
  select(year, diferencia_dias, individuals)
```

``` r
Datos_dias_anuales <- Datos_dias_cor %>%
  group_by(year) %>%
  summarise(
    total_dias = sum(diferencia_dias, na.rm = TRUE),
    total_individuos = sum(individuals, na.rm = TRUE)
  )
```

La correlacion entre el número de dias que se ha puesto la trampa y el
número de individuos registrados:

``` r
tabla_cor <- Datos_dias_anuales %>%
summarize(corrdias = cor(total_dias, total_individuos))
kable(tabla_cor)
```

|  corrdias |
|----------:|
| 0.5149194 |

<div class="figure" style="text-align: center">

<img src="index_files/figure-gfm/unnamed-chunk-28-1.png" alt="Figura 6. Registros por esfuerzo de muestreo"  />
<p class="caption">

Figura 6. Registros por esfuerzo de muestreo
</p>

</div>

# 4 Conclusión

Tras el análisis de los datos, hemos podido observar que apenas han
habido relaciones significativas entre las variables. Esto se traduce en
que el paso de los años y el consecuente aumento de la temperatura no
parece afectar en gran medida a las comunidades de Lepidopteros y
Coleopteros.

A pesar de haber obtenido relaciones significativas, hay una tendencia
positiva en la abundancia y riqueza de ambos grupos con el paso del
tiempo. Sin embargo, esta tendencia **no se debe malinterpretar**,
puesto que la toma de datos base del estudio original **NO sigue un
esfuerzo de muestreo constante**, sino que presenta irregularidades que
ponen en duda los resultados obtenidos, ya que estos no son comparables.

En conclusión, no es posible evaluar de forma correcta estas comunidades
de insectos por lo mencionado anteriormente y que se requiere de más
estudios capaces de sobrepasar las limitaciones de este proyecto.

# 5 Bibliografía

Para elaborar este informe se ha utilizado el software R ([R Core Team
2026](#ref-R-base)) y los paquetes dplyr ([Wickham, François, et al.
2026](#ref-R-dplyr)), ggplot2 ([<span class="nocase">Wickham, Chang, et
al.</span> 2026](#ref-R-ggplot2)) y knitr ([Xie 2026](#ref-R-knitr))

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-R-base" class="csl-entry">

R Core Team. 2026. *R: A Language and Environment for Statistical
Computing*. R Foundation for Statistical Computing.
<https://doi.org/10.32614/R.manuals>.

</div>

<div id="ref-thomsen2015a" class="csl-entry">

Thomsen, Philip Francis, Peter Søgaard Jørgensen, Hans Henrik Bruun, et
al. 2015. “Resource Specialists Lead Local Insect Community Turnover
Associated with Temperature Analysis of an 18-Year Full-Seasonal Record
of Moths and Beetles.” *Journal of Animal Ecology* 85 (1): 251–61.
<https://doi.org/10.1111/1365-2656.12452>.

</div>

<div id="ref-R-ggplot2" class="csl-entry">

<span class="nocase">Wickham, Hadley, Winston Chang, Lionel Henry, et
al.</span> 2026. *Ggplot2: Create Elegant Data Visualisations Using the
Grammar of Graphics*. <https://ggplot2.tidyverse.org>.

</div>

<div id="ref-R-dplyr" class="csl-entry">

Wickham, Hadley, Romain François, Lionel Henry, Kirill Müller, and Davis
Vaughan. 2026. *Dplyr: A Grammar of Data Manipulation*.
<https://dplyr.tidyverse.org>.

</div>

<div id="ref-R-knitr" class="csl-entry">

Xie, Yihui. 2026. *Knitr: A General-Purpose Package for Dynamic Report
Generation in r*. <https://yihui.org/knitr/>.

</div>

</div>
