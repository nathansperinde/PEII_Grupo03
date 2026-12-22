# Questão 3 - Mudança entre 2021 e 2025

library(dplyr)

source("scripts/00_preparacao_dados.R")

# 1. Preparação dos dados

dados_q3 <- data.frame(
  id_municipio = dados_v03$id_municipio,
  sustentabilidade_2021 = dados_v03$sustentabilidade_2021,
  sustentabilidade_2025 = dados_v03$sustentabilidade_2025
)

dados_q3$diferenca <- round(
  dados_q3$sustentabilidade_2025 -
    dados_q3$sustentabilidade_2021,
  2
)

# 2. Análise descritiva

# 2.1. Estatísticas descritivas

tabela_q3 <- dados_q3 %>%
  select(-id_municipio) %>%
  stack() %>%
  group_by(variavel = ind) %>%
  summarise(
    N = n(),
    Media = mean(values),
    Mediana = median(values),
    SD = sd(values),
    Minimo = min(values),
    Q1 = quantile(values, 0.25),
    Q3 = quantile(values, 0.75),
    Maximo = max(values),
    AIQ = IQR(values)
  )

tabela_q3

# 2.2. Frequências das diferenças

frequencias_q3 <- table(
  factor(
    sign(dados_q3$diferenca),
    levels = c(-1, 0, 1),
    labels = c("Diminuição", "Sem alteração", "Aumento")
  )
)

tabela_frequencias_q3 <- cbind(
  Frequencia = frequencias_q3,
  Percentagem = round(prop.table(frequencias_q3) * 100, 2)
)

tabela_frequencias_q3

# 2.3. Boxplot

boxplot(
  dados_q3$diferenca,
  main = "Diferenças no rácio de sustentabilidade",
  ylab = "Diferença no rácio (2025 - 2021)",
  col = "lightblue"
)

# 2.4. Histograma

hist(
  dados_q3$diferenca,
  main = "Distribuição das diferenças",
  xlab = "Diferença no rácio (2025 - 2021)",
  ylab = "Frequência",
  col = "lightblue"
)

# 3. Avaliação dos pressupostos

# 3.1. Teste de normalidade

shapiro_q3 <- shapiro.test(dados_q3$diferenca)

shapiro_q3

qqnorm(
  dados_q3$diferenca,
  main = "Q-Q Plot das diferenças"
)

qqline(dados_q3$diferenca, col = "red")

# 3.2. Avaliação da simetria

quantis_q3 <- quantile(
  dados_q3$diferenca,
  c(0.10, 0.25, 0.50, 0.75, 0.90)
)

quantis_q3

# 3.3. Diferenças nulas e empates

diferencas_nao_nulas_q3 <- dados_q3$diferenca[
  dados_q3$diferenca != 0
]

# Diferenças nulas

sum(dados_q3$diferenca == 0)

# Diferenças não nulas

length(diferencas_nao_nulas_q3)

# Existência de empates nos valores absolutos

any(duplicated(abs(diferencas_nao_nulas_q3)))

# 4. Teste de Wilcoxon sinalizado

# H0: centro da distribuição das diferenças = 0
# H1: centro da distribuição das diferenças != 0

teste_wilcoxon_q3 <- wilcox.test(
  dados_q3$diferenca,
  mu = 0,
  alternative = "two.sided",
  exact = FALSE,
  correct = FALSE
)

teste_wilcoxon_q3