# Grupo 3 - Versão V03

library(readxl)

# 1. Configuração do trabalho

versao <- "V03"

ficheiro <- file.path(
  "dados",
  "Base_PORDATA_Municipios_TG.xlsx"
)

# 2. Importação dos dados

dados <- read_excel(ficheiro, sheet = "Dados")

amostras <- read_excel(ficheiro, sheet = "Amostras")

# 3. Seleção da amostra do grupo

amostra_v03 <- amostras[amostras$versao == versao, ]

# 4. Junção dos dados

dados_v03 <- merge(
  amostra_v03["id_municipio"],
  dados,
  by = "id_municipio"
)

# 5. Validação da amostra

stopifnot(
  nrow(dados) == 308,
  nrow(amostra_v03) == 120,
  nrow(dados_v03) == 120,
  !anyDuplicated(dados$id_municipio),
  !anyDuplicated(amostra_v03$id_municipio),
  !anyDuplicated(dados_v03$id_municipio),
  all(amostra_v03$id_municipio %in% dados$id_municipio)
)

# 6. Validação das variáveis de análise

variaveis <- c(
  "ganho_1400",
  "idosos_25",
  "variacao_pop_2021_2025_pct",
  "sustentabilidade_2021",
  "sustentabilidade_2025",
  "ganho_mensal_2023_eur"
)

valores_ausentes <- colSums(is.na(dados_v03[variaveis]))

stopifnot(all(valores_ausentes == 0))

# 7. Resultados da preparação

cat("Versão:", versao, "\n")
cat("Total de municípios na base:", nrow(dados), "\n")
cat("Total de municípios na amostra:", nrow(dados_v03), "\n")
cat("Total de variáveis na amostra:", ncol(dados_v03), "\n")
cat("Total de variáveis de análise:", length(variaveis), "\n")
cat("Total de valores ausentes:", sum(valores_ausentes), "\n")