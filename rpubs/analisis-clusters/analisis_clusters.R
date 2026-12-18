# Analisis Clusters
# Fuente: https://rpubs.com/mnokid/1483618
# Código copiado tal como aparece publicado en RPubs (bloques en orden).

library(readxl)
library(ggplot2)
library(tidyverse)

library(factoextra)

library(cluster)
library(dplyr)

#Importacion y visualizacion del header de los datos
df <- read.csv("/Users/lukas/Downloads/NBA_Cluster_600.csv", header=TRUE, quote = "\"" , sep = ",")
head(df)

str(df)

rownames(df) <- make.unique(df$jugador)
df_numerico <- df %>% select(-posicion, -equipo_actual, -jugador)
df_escalado <- scale(df_numerico)

fviz_nbclust(x = df_escalado, FUNcluster = kmeans, method = "wss",
diss = dist(df_escalado, method = "euclidean")) +
geom_vline(xintercept = 4, linetype = 2)

set.seed(123)
km_clusters <- kmeans(x = df_escalado, centers = 3, nstart = 25)

fviz_cluster(object = km_clusters, data = df_escalado,geom= ("point"),show.clust.cent = TRUE,
ellipse.type = "euclid", star.plot = TRUE, repel = TRUE) +
theme_bw() +
theme(legend.position = "none")

# 4a
df_resultados <- df %>% mutate(Cluster = km_clusters$cluster)
tabla_tamanos <- df_resultados %>%
  count(Cluster, name = "Cantidad_Jugadores") %>%
  mutate(Porcentaje = round((Cantidad_Jugadores / sum(Cantidad_Jugadores)) * 100, 1))

print("Tamaño de los Clústeres:")

print(tabla_tamanos)

# 4b
resumen_elite <- df_resultados %>%
  group_by(Cluster) %>%
  summarise(
    Cantidad = n(),
    Promedio_Eficiencia = round(mean(eficiencia, na.rm = TRUE), 2),
    Promedio_Puntos = round(mean(puntos_pp, na.rm = TRUE), 2),
    Promedio_Salario = round(mean(salario_millones, na.rm = TRUE), 2)
  ) %>%
  arrange(desc(Promedio_Eficiencia)) 

print("Resumen de rendimiento por Clúster:")

print(resumen_elite)

df_resultados$Cluster <- as.factor(df_resultados$Cluster)

# Diagrama de caja para Eficiencia
ggplot(df_resultados, aes(x = Cluster, y = eficiencia, fill = Cluster)) +
  geom_boxplot() +
  labs(title = "Distribución de Eficiencia por Clúster", 
       x = "Clúster", y = "Eficiencia") +
  theme_minimal()

# Diagrama de caja para Puntos por Partido
ggplot(df_resultados, aes(x = Cluster, y = puntos_pp, fill = Cluster)) +
  geom_boxplot() +
  labs(title = "Distribución de Puntos por Partido por Clúster", 
       x = "Clúster", y = "Puntos por Partido") +
  theme_minimal()

# Diagrama de caja para Salario en Millones
ggplot(df_resultados, aes(x = Cluster, y = salario_millones, fill = Cluster)) +
  geom_boxplot() +
  labs(title = "Distribución de Salario (Millones) por Clúster", 
       x = "Clúster", y = "Salario en Millones") +
  theme_minimal()

# 5 jugadores mas eficientes
df_resultados %>% 
  filter(Cluster == 3) %>% 
  select(jugador, posicion, eficiencia, puntos_pp, asistencias_pp, rebotes_pp) %>% 
  arrange(desc(eficiencia)) %>% 
  head(10)

# a) Calcule la matriz de distancias euclidianas.
matriz_distancias <- dist(df_escalado, method = "euclidean")

# b) Aplique el metodo de enlace Ward.D2.
modelo_jerarquico <- hclust(matriz_distancias, method = "ward.D2")

# c) Construya el dendrograma correspondiente
fviz_dend(x = modelo_jerarquico,
          
          cex = 0.5,                  
          show_labels = FALSE,        
          main = "Dendrograma de Jugadores NBA (Método Ward.D2)",
          ylab = "Distancia o Altura",
          xlab = "Jugadores") + 
  theme_minimal()

# Corte en 4 grupos
grupos_jerarquicos <- cutree(modelo_jerarquico, k = 4)

df_resultados <- df_resultados %>%
  mutate(Cluster_Jerarquico = as.factor(grupos_jerarquicos))

fviz_dend(x = modelo_jerarquico, 
          k = 4,                      # Fuerza el corte en 4 ramas
          show_labels = FALSE,        
          palette = "jco",            
          rect = TRUE,                
          main = "Corte Horizontal del Dendrograma (k = 4)")
