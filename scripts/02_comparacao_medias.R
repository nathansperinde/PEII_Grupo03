# Questão 2 - Comparação de médias

library(dplyr)

source("scripts/00_preparacao_dados.R")

# 1. Preparação dos dados

dados_q2 <- data.frame(
  grupo = factor(
    dados_v03$idosos_25,
    levels = c(1, 0),
    labels = c("Idosos >= 25%", "Idosos < 25%")
  ),
  variacao_pop = dados_v03$variacao_pop_2021_2025_pct
)

grupo1_q2 <- dados_q2$variacao_pop[
  dados_q2$grupo == "Idosos >= 25%"
]

grupo2_q2 <- dados_q2$variacao_pop[
  dados_q2$grupo == "Idosos < 25%"
]

# 2. Análise descritiva

# 2.1. Estatísticas descritivas

tabela_q2 <- dados_q2 %>%
  group_by(grupo) %>%
  summarise(
    N = n(),
    Media = mean(variacao_pop),
    Mediana = median(variacao_pop),
    SD = sd(variacao_pop),
    Minimo = min(variacao_pop),
    Q1 = quantile(variacao_pop, 0.25),
    Q3 = quantile(variacao_pop, 0.75),
    Maximo = max(variacao_pop),
    AIQ = IQR(variacao_pop)
  )

tabela_q2

# 2.2. Boxplots

boxplot(
  variacao_pop ~ grupo,
  data = dados_q2,
  main = "Variação populacional por grupo",
  ylab = "Variação populacional (%)",
  col = c("lightblue", "lightgreen")
)

# 2.3. Histogramas

intervalos_q2 <- hist(dados_q2$variacao_pop, plot = FALSE)$breaks

par(mfrow = c(1, 2))

hist(
  grupo1_q2,
  breaks = intervalos_q2,
  freq = FALSE,
  main = "Idosos >= 25%",
  xlab = "Variação populacional (%)",
  ylab = "Densidade",
  col = "lightblue"
)

hist(
  grupo2_q2,
  breaks = intervalos_q2,
  freq = FALSE,
  main = "Idosos < 25%",
  xlab = "Variação populacional (%)",
  ylab = "Densidade",
  col = "lightgreen"
)

par(mfrow = c(1, 1))

# 3. Estimativa pontual da diferença entre médias

diferenca_medias_q2 <- mean(grupo1_q2) - mean(grupo2_q2)

cat(
  "Diferença entre médias:",
  round(diferenca_medias_q2, 4),
  "pontos percentuais\n"
)

# 4. Avaliação dos pressupostos

# 4.1. Gráficos Q-Q

par(mfrow = c(1, 2))

qqnorm(grupo1_q2, main = "Idosos >= 25%")
qqline(grupo1_q2, col = "red")

qqnorm(grupo2_q2, main = "Idosos < 25%")
qqline(grupo2_q2, col = "red")

par(mfrow = c(1, 1))

# 4.2. Testes de normalidade de Shapiro-Wilk

shapiro1_q2 <- shapiro.test(grupo1_q2)
shapiro2_q2 <- shapiro.test(grupo2_q2)

# Teste de Shapiro-Wilk - Idosos >=25%
shapiro1_q2

# Teste de Shapiro-Wilk - Idosos <25%
shapiro2_q2

# 5. Teste t de Welch

# H0: média do grupo 1 = média do grupo 2
# H1: média do grupo 1 != média do grupo 2

teste_welch_q2 <- t.test(
  grupo1_q2,
  grupo2_q2,
  alternative = "two.sided",
  var.equal = FALSE,
  conf.level = 0.95
)

teste_welch_q2

# 6. Teste complementar de Mann-Whitney

# H0: as distribuições dos grupos são iguais
# H1: as distribuições dos grupos diferem

teste_mann_whitney_q2 <- wilcox.test(
  grupo1_q2,
  grupo2_q2,
  alternative = "two.sided",
  exact = FALSE,
  correct = FALSE
)

teste_mann_whitney_q2