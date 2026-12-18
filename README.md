# Proyectos de análisis de datos

Repositorio con los enlaces a mis proyectos y el código R de mis publicaciones en [RPubs](https://rpubs.com/mnokid).

## Dashboards

### Control de Robos — Dpto. 93 Carnes (Pruebas)

🔗 [Ver reporte en Data Studio (Looker Studio)](https://datastudio.google.com/reporting/3a7abd47-19d1-4312-9bcd-6b4ad2df501f/page/3ffFG)

Proyecto de control de robos que además genera alertas cuando la información está mal ingresada. El reporte tiene dos páginas:

- **Resumen de Mermas**: total de faltantes y faltantes por corte de producto, por día de la semana y por bloque horario (mañana, tarde y cierre), con filtros por período, corte de producto y día.
- **Auditoría y Cruce de Conteos**: cruce entre apertura, ventas y cierre. Compara el faltante reportado con el faltante teórico, muestra el descuadre total y marca alertas como *Cierre sin Ventas Registradas*, *Conteo Erróneo* o *Apertura menor a Cierre anterior*.

## Código R (RPubs)

| Carpeta | Publicación | Contenido |
|---|---|---|
| [`rpubs/analisis-clusters`](rpubs/analisis-clusters) | [Analisis Clusters](https://rpubs.com/mnokid/1483618) | Clustering de jugadores NBA con K-Means y clustering jerárquico (Ward.D2) |
| [`rpubs/2-de-abril-clase`](rpubs/2-de-abril-clase) | [2_de_abril_clase](https://rpubs.com/mnokid/1416929) | Análisis exploratorio de factores de rendimiento estudiantil con ggplot2 |
| [`rpubs/analisis-de-rrss`](rpubs/analisis-de-rrss) | [Análisis de RRSS](https://rpubs.com/mnokid/1444498) | Análisis de Redes Sociales e Impacto en Compras (archivo .Rmd original) |

Otras publicaciones en RPubs:

- [Resumen Estadistica Basica](https://rpubs.com/mnokid/1419424)

## Estructura

```
.
├── README.md
└── rpubs/
    ├── analisis-clusters/
    │   └── analisis_clusters.R
    ├── 2-de-abril-clase/
    │   └── 2_de_abril_clase.R
    └── analisis-de-rrss/
        └── analisis_de_rrss.Rmd
```

## Notas

- Los archivos `.R` están copiados tal como aparecen en RPubs; `analisis_de_rrss.Rmd` es el archivo fuente original.
- Los scripts leen archivos CSV desde rutas locales (`/Users/lukas/...`). Los datos no están incluidos en este repositorio, así que para ejecutarlos hay que ajustar esas rutas.
