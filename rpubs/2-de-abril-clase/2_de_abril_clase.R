# 2_de_abril_clase
# Fuente: https://rpubs.com/mnokid/1416929
# Código copiado tal como aparece publicado en RPubs (bloques en orden).

library(ggplot2)
library(tidyverse)

df <- read.csv("/Users/lukas/Desktop/Universidad/2026/1r semestre/Estadistica Multivariada/StudentPerformanceFactors.csv", sep = ",", header = TRUE, quote = "/")

head(df)

df %>% ggplot(aes(x = School_Type)) + geom_bar()

df %>% ggplot(aes(x = Access_to_Resources)) + geom_bar()

df %>% ggplot(aes(x = Exam_Score)) + geom_histogram(binwidth = 2)

df %>% ggplot(aes(x = Hours_Studied)) + geom_histogram(binwidth = 2)

df %>% ggplot(aes(x = Hours_Studied)) + geom_density()

df %>% summarise(
  promedio_horas_estudiadas = mean(Hours_Studied),
  mediana_hohras_estudiadas = median(Hours_Studied)
)

df %>% ggplot(aes(x = Attendance)) + geom_boxplot()

df %>% ggplot(aes(x = Hours_Studied)) + geom_boxplot()

df %>% ggplot(aes(x = Attendance, y = Exam_Score, colour = Gender)) + geom_smooth(method = lm) + geom_point()

df %>% select(Attendance, Exam_Score) %>% cor()

df %>% ggplot(aes(x = Hours_Studied, y = Exam_Score)) + geom_smooth(method = lm) + geom_point()

df %>% select(Hours_Studied, Exam_Score) %>%  filter(Exam_Score < 80) %>% cor()

df %>% ggplot(aes(x = Parental_Involvement, y = Exam_Score, colour = Parental_Involvement)) + geom_boxplot()

df %>% group_by(Parental_Involvement) %>%  summarise( mediana_nota_examen = median(Exam_Score),
                                                                                   promedio_notas = mean(Exam_Score))

df %>% ggplot(aes(x=Internet_Access,fill =Family_Income)) + geom_bar(position="fill")

df %>% ggplot(aes(x= Previous_Scores, y= Exam_Score, colour = Motivation_Level))+facet_grid(. ~Motivation_Level) +geom_point()
