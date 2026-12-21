# Planeamento metodológico

Trabalho de Inferência Estatística de Probabilidade e Estatística II — Grupo 3, versão V03 (Ganho, envelhecimento e crescimento).

## 1. Enquadramento geral

O trabalho utiliza uma amostra de 120 municípios portugueses, selecionados através do código V03 na folha `Amostras` e associados à folha `Dados` pelo identificador `id_municipio`. A base de dados original contém os 308 municípios portugueses.

A unidade de análise é o município. Os resultados inferenciais serão interpretados no âmbito de um modelo de superpopulação municipal, assumindo observações independentes e representativas para efeitos do exercício, conforme definido no enunciado.

Na interpretação dos dados, devem ser consideradas as seguintes particularidades:

- Os indicadores demográficos referem-se a 2025.
- Os rácios comparativos referem-se a 2021 e 2025.
- O ganho médio mensal refere-se a 2023 e representa o ganho dos trabalhadores por conta de outrem, não o rendimento de todos os residentes.
- O rácio de envelhecimento representa o número de idosos por jovem.
- O rácio de sustentabilidade potencial representa o número de pessoas entre os 15 e os 64 anos por idoso.
- As percentagens da base de dados encontram-se na escala de 0 a 100.
- Nas comparações temporais, deve ser preservado o emparelhamento por município.

## 2. Critérios metodológicos

Em todas as questões será considerado:

- Nível de significância: 5% (α = 0,05).
- Nível de confiança: 95%.

Cada questão deverá apresentar:

1. Identificação e classificação das variáveis.
2. Análise estatística descritiva.
3. Representação gráfica adequada.
4. Formulação das hipóteses estatísticas.
5. Identificação e avaliação dos pressupostos dos métodos considerados.
6. Justificação da abordagem selecionada.
7. Aplicação dos métodos estatísticos em R.
8. Apresentação das estimativas, medidas de incerteza pertinentes e resultados numéricos.
9. Interpretação e conclusão no contexto do problema.

A seleção dos métodos deve considerar a natureza das variáveis, a independência ou o emparelhamento das observações, os pressupostos estatísticos e o objetivo específico de cada questão.

Os métodos paramétricos e não paramétricos serão considerados sempre que metodologicamente adequados, privilegiando os conteúdos abordados nas unidades curriculares de Probabilidade e Estatística I e II.

Quando o enunciado especificar uma determinada abordagem, apenas serão utilizados métodos compatíveis com essa exigência.

Os testes alternativos e complementares devem ser claramente identificados, sobretudo quando não testam exatamente a mesma hipótese do teste principal.

Cada questão constitui um exercício de inferência separado. Os resultados não devem ser interpretados conjuntamente como uma única conclusão confirmatória sem discutir a multiplicidade dos testes realizados.

## 3. Questão 1 — Proporção de municípios

### Objetivo

Estimar a proporção de municípios cujo ganho médio mensal é igual ou superior a 1 400 euros, apresentar um intervalo de confiança de 95% e testar se essa proporção difere de 50%.

### Variável

| Variável | Tipo | Descrição |
|---|---|---|
| `ganho_1400` | Qualitativa nominal dicotómica | 1: ganho ≥ 1 400 €; 0: ganho inferior a 1 400 € |

### Análise descritiva

- Frequências absolutas e relativas.
- Percentagem de municípios em cada categoria.
- Estimativa pontual da proporção.

A estimativa da proporção amostral pode ser fundamentada através dos métodos dos momentos e da máxima verosimilhança, que, neste caso, conduzem ao mesmo estimador.

### Representação gráfica

- Gráfico de barras das frequências ou percentagens.

### Hipóteses estatísticas

- H₀: p = 0,5
- H₁: p ≠ 0,5

Em que p representa a proporção de municípios cujo ganho médio mensal é igual ou superior a 1 400 euros.

### Avaliação dos pressupostos

- Variável binária, com categorias mutuamente exclusivas e exaustivas.
- Independência das observações.
- Verificação das frequências esperadas para os métodos aproximados.

Para o teste aproximado de uma proporção, devem ser verificadas as condições:

- np₀ ≥ 5
- n(1 − p₀) ≥ 5

Na amostra V03, ambas as frequências esperadas são iguais a 60, pelo que estas condições são satisfeitas.

### Métodos estatísticos

| Método | Finalidade | Classificação | Função R |
|---|---|---|---|
| Teste binomial exato | Testar a proporção utilizando a distribuição binomial | Principal | `binom.test(...)` |
| Qui-quadrado de ajustamento | Comparar as frequências observadas com as esperadas | Alternativo | `chisq.test(..., p = c(0.5, 0.5))` |
| Teste aproximado de proporções | Testar a proporção por aproximação assintótica | Alternativo | `prop.test(..., correct = FALSE)` |

O teste Z bilateral, o teste aproximado de proporções sem correção de continuidade e o qui-quadrado de ajustamento são matematicamente equivalentes neste problema. Os seus resultados não devem ser interpretados como evidências estatísticas independentes.

### Estimativas e medidas de incerteza

- Proporção amostral.
- Intervalo de confiança de Wald.
- Intervalo de confiança de Wilson.
- Intervalo de confiança exato de Clopper-Pearson.

O intervalo de Wald permite estabelecer uma comparação com os intervalos de Wilson e Clopper-Pearson, devendo ser consideradas as suas limitações quando a proporção se encontra próxima de zero ou um.

### Principais funções R

- `table(...)`
- `prop.table(...)`
- `barplot(...)`
- `qnorm(...)`
- `binom.test(...)`
- `chisq.test(...)`
- `prop.test(...)`

## 4. Questão 2 — Comparação de médias

### Objetivo

Comparar a variação populacional entre 2021 e 2025 dos municípios com pelo menos 25% de residentes com 65 ou mais anos e dos restantes municípios.

Pretende-se estimar a diferença entre as médias, considerando o primeiro grupo menos o segundo, apresentar um intervalo de confiança de 95% e testar se as médias diferem, sem assumir igualdade de variâncias.

### Variáveis

| Variável | Tipo | Descrição |
|---|---|---|
| `variacao_pop_2021_2025_pct` | Quantitativa contínua | Variação percentual da população entre 2021 e 2025 |
| `idosos_25` | Qualitativa nominal dicotómica | 1: idosos ≥ 25%; 0: idosos abaixo de 25% |

### Análise descritiva

Para cada grupo:

- Dimensão amostral.
- Média e mediana.
- Desvio-padrão.
- Quartis e amplitude interquartil.
- Mínimo e máximo.

### Representação gráfica

- Boxplots por grupo.
- Histogramas, quando pertinentes.
- Gráficos Q-Q para avaliação da normalidade.

### Hipóteses estatísticas — comparação de médias

- H₀: μ₁ − μ₂ = 0
- H₁: μ₁ − μ₂ ≠ 0

Em que:

- μ₁ representa a média populacional da variação dos municípios com pelo menos 25% de residentes idosos.
- μ₂ representa a média populacional da variação dos restantes municípios.

### Avaliação dos pressupostos

- Independência entre as observações e entre os grupos.
- Natureza quantitativa da variável de resposta.
- Avaliação da normalidade em cada grupo através do teste de Shapiro-Wilk e de representações gráficas.
- Avaliação descritiva da dispersão dos grupos.

Hipóteses do teste de Shapiro-Wilk:

- H₀: os dados provêm de uma população com distribuição normal.
- H₁: os dados não provêm de uma população com distribuição normal.

Não será imposta igualdade de variâncias, conforme indicado no enunciado.

### Métodos estatísticos

| Método | Finalidade | Classificação | Função R |
|---|---|---|---|
| Shapiro-Wilk | Avaliar a normalidade por grupo | Avaliação dos pressupostos | `shapiro.test(...)` |
| Teste t de Welch | Comparar as médias de duas populações independentes sem impor igualdade de variâncias | Principal | `t.test(..., var.equal = FALSE)` |
| Mann-Whitney | Comparar as distribuições dos grupos através dos postos | Complementar | `wilcox.test(..., paired = FALSE, exact = FALSE, correct = FALSE)` |

### Hipóteses estatísticas — Mann-Whitney

- H₀: as distribuições populacionais dos dois grupos são iguais.
- H₁: as distribuições populacionais dos dois grupos diferem.

O teste de Mann-Whitney constitui uma análise não paramétrica complementar, não sendo um teste direto da igualdade das médias.

A existência de empates não impede a sua aplicação, devendo ser utilizada a aproximação assintótica com correção da variância para empates.

O argumento `correct = FALSE` desativa a correção de continuidade, não a correção para empates.

### Estimativas e medidas de incerteza

- Diferença entre as médias amostrais.
- Intervalo de confiança de Welch para a diferença entre médias.
- Estatística de teste e valor-p dos métodos aplicados.

A diferença entre as médias da variação populacional deverá ser expressa em pontos percentuais.

### Principais funções R

- `mean(...)`
- `median(...)`
- `sd(...)`
- `quantile(...)`
- `summary(...)`
- `boxplot(...)`
- `qqnorm(...)`
- `qqline(...)`
- `shapiro.test(...)`
- `t.test(..., var.equal = FALSE)`
- `wilcox.test(..., paired = FALSE, exact = FALSE, correct = FALSE)`

## 5. Questão 3 — Mudança entre 2021 e 2025

### Objetivo

Avaliar se ocorreu uma mudança sistemática no rácio de sustentabilidade potencial dos municípios entre 2021 e 2025, utilizando um método baseado em postos, sem assumir normalidade.

### Variáveis

| Variável | Tipo | Descrição |
|---|---|---|
| `sustentabilidade_2021` | Quantitativa | Rácio de sustentabilidade potencial em 2021 |
| `sustentabilidade_2025` | Quantitativa | Rácio de sustentabilidade potencial em 2025 |

As observações encontram-se emparelhadas por município.

Será criada uma variável de diferenças correspondente ao rácio de 2025 menos o rácio de 2021.

- Diferença positiva: aumento do rácio.
- Diferença negativa: diminuição do rácio.
- Diferença nula: manutenção do rácio à precisão publicada.

As diferenças deverão ser arredondadas às duas casas decimais dos valores originais, de forma a evitar diferenças ou empates artificiais provocados pela representação numérica.

### Análise descritiva

- Estatísticas descritivas dos rácios em 2021 e 2025.
- Média, mediana, desvio-padrão e quartis das diferenças.
- Frequências de diferenças positivas, negativas e nulas.
- Avaliação da forma e da simetria da distribuição das diferenças.

### Representação gráfica

- Histograma das diferenças.
- Boxplot das diferenças.

### Hipóteses estatísticas

Considerando um modelo simétrico de localização para a distribuição das diferenças:

- H₀: o centro da distribuição das diferenças é igual a zero.
- H₁: o centro da distribuição das diferenças é diferente de zero.

### Avaliação dos pressupostos

- Emparelhamento correto das observações por município.
- Independência entre os pares de observações.
- Magnitudes das diferenças interpretáveis.
- Avaliação da simetria das diferenças.
- Identificação das diferenças nulas e dos empates entre os valores absolutos das diferenças.

A normalidade não constitui um pressuposto do método solicitado, pelo que não será necessário realizar um teste de normalidade para a sua seleção.

Na amostra V03 foram preliminarmente identificadas seis diferenças nulas e empates entre os valores absolutos das diferenças. Assim, deverá ser utilizada a aproximação assintótica do teste de Wilcoxon, com tratamento adequado dos empates.

### Método estatístico

| Método | Finalidade | Classificação | Função R |
|---|---|---|---|
| Wilcoxon sinalizado | Avaliar um deslocamento de localização numa distribuição de diferenças emparelhadas | Principal | `wilcox.test(..., paired = TRUE, exact = FALSE, correct = FALSE)` |

O teste também pode ser aplicado diretamente à variável de diferenças, considerando um valor de referência igual a zero.

A aplicação do teste pressupõe que a simetria da distribuição das diferenças seja razoavelmente plausível.

Não será aplicado o teste t emparelhado, uma vez que o enunciado solicita expressamente um método baseado em postos, sem assumir normalidade.

### Estimativas e medidas de incerteza

- Mediana e média descritiva das diferenças.
- Frequências e percentagens de aumentos, diminuições e alterações nulas.
- Estatística V do teste de Wilcoxon e respetivo valor-p.
- Eventual intervalo de confiança para o parâmetro de localização compatível com Wilcoxon, caso considerado pertinente.

### Principais funções R

- `round(...)`
- `summary(...)`
- `median(...)`
- `sd(...)`
- `hist(...)`
- `boxplot(...)`
- `table(...)`
- `wilcox.test(..., paired = TRUE, exact = FALSE, correct = FALSE)`

## 6. Questão 4 — Associação entre categorias

### Objetivo

Avaliar se ter um ganho médio mensal igual ou superior a 1 400 euros está associado à presença de pelo menos 25% de residentes com 65 ou mais anos.

### Variáveis

| Variável | Tipo | Descrição |
|---|---|---|
| `ganho_1400` | Qualitativa nominal dicotómica | 1: ganho ≥ 1 400 €; 0: ganho inferior a 1 400 € |
| `idosos_25` | Qualitativa nominal dicotómica | 1: idosos ≥ 25%; 0: idosos abaixo de 25% |

Os indicadores referem-se a anos diferentes: 2023 e 2025, respetivamente.

### Análise descritiva

- Tabela de contingência 2 × 2.
- Frequências absolutas.
- Frequências relativas e percentagens condicionais.

As frequências absolutas devem corresponder a contagens de municípios, não de residentes.

### Representação gráfica

- Gráfico de barras agrupadas ou proporcionais.

### Hipóteses estatísticas

- H₀: existe independência entre as variáveis `ganho_1400` e `idosos_25`.
- H₁: existe associação entre as duas variáveis.

### Avaliação dos pressupostos

- Variáveis categóricas.
- Independência das observações.
- Tabela de contingência constituída por frequências absolutas.
- Verificação das frequências esperadas para o teste do qui-quadrado.

De acordo com a regra de Cochran:

- Nenhuma frequência esperada deve ser inferior a 1.
- No máximo, 20% das frequências esperadas podem ser inferiores a 5.

Na amostra V03, uma das quatro frequências esperadas é inferior a cinco, correspondendo a 25% das células. Assim, o pressuposto para a aplicação do teste assintótico do qui-quadrado não é satisfeito.

### Métodos estatísticos

| Método | Finalidade | Classificação | Função R |
|---|---|---|---|
| Qui-quadrado de independência | Avaliar a independência entre variáveis categóricas | Inicialmente considerado, mas excluído após avaliação dos pressupostos | `chisq.test(...)` |
| Teste exato de Fisher | Avaliar a independência entre variáveis categóricas sem exigir frequências esperadas elevadas | Principal | `fisher.test(..., alternative = "two.sided")` |

O teste do qui-quadrado será utilizado apenas para auxiliar a avaliação das frequências esperadas, não sendo o seu valor-p assintótico utilizado como fundamento da conclusão.

### Estimativas e medidas de incerteza

- Percentagens condicionais.
- Odds ratio.
- Intervalo de confiança de 95% do odds ratio.
- Valor-p do teste exato de Fisher.

A interpretação do odds ratio deve considerar a ordem das categorias na tabela de contingência.

A existência de associação estatística não implica causalidade.

### Principais funções R

- `table(...)`
- `prop.table(...)`
- `barplot(...)`
- `chisq.test(...)$expected`
- `fisher.test(...)`

## 7. Questão 5 — Associação por ordenação

### Objetivo

Avaliar se os municípios com maior ganho médio mensal tendem a ocupar posições mais elevadas ou mais baixas na ordenação pela variação populacional entre 2021 e 2025.

Pretende-se identificar a direção e a intensidade da associação e testar a ausência de associação monótona, utilizando os postos das observações.

### Variáveis

| Variável | Tipo | Descrição |
|---|---|---|
| `ganho_mensal_2023_eur` | Quantitativa | Ganho médio mensal em 2023 |
| `variacao_pop_2021_2025_pct` | Quantitativa | Variação percentual da população entre 2021 e 2025 |

### Análise descritiva

Para ambas as variáveis:

- Média e mediana.
- Desvio-padrão.
- Quartis.
- Mínimo e máximo.
- Identificação de valores empatados.

### Representação gráfica

- Gráfico de dispersão.

O ganho médio mensal será representado no eixo horizontal e a variação populacional no eixo vertical. Cada ponto deverá representar um município.

### Hipóteses estatísticas — Spearman

- H₀: ρₛ = 0
- H₁: ρₛ ≠ 0

Em que ρₛ representa o coeficiente populacional de correlação de Spearman.

### Hipóteses estatísticas — Kendall

- H₀: τ = 0
- H₁: τ ≠ 0

Em que τ representa o coeficiente populacional de correlação de Kendall.

### Avaliação dos pressupostos

- Variáveis pelo menos ordinais e não constantes.
- Emparelhamento das observações por município.
- Independência entre os pares de observações.
- Identificação de empates nos postos.

A normalidade e a linearidade não constituem pressupostos dos métodos selecionados.

Na amostra V03 foram identificados empates na variável `variacao_pop_2021_2025_pct`, pelo que deverá ser utilizada a aproximação assintótica dos testes.

No cálculo da correlação de Spearman, não será utilizada a fórmula simplificada baseada na soma dos quadrados das diferenças entre postos, uma vez que esta pressupõe ausência de empates.

Deverão ser utilizados postos médios para os valores empatados. No caso de Kendall, será utilizado o coeficiente tau-b, que considera os empates.

### Métodos estatísticos

| Método | Finalidade | Classificação | Função R |
|---|---|---|---|
| Correlação de Spearman | Avaliar a direção e a intensidade da associação monótona através dos postos | Principal | `cor.test(..., method = "spearman", exact = FALSE, continuity = FALSE)` |
| Correlação de Kendall | Avaliar a associação por meio de pares concordantes e discordantes | Alternativo | `cor.test(..., method = "kendall", exact = FALSE, continuity = FALSE)` |

A correlação de Pearson não será aplicada, uma vez que o enunciado solicita especificamente métodos baseados nos postos das observações.

### Estimativas e medidas de incerteza

- Coeficiente de correlação de Spearman.
- Coeficiente de correlação de Kendall.
- Estatísticas de teste e respetivos valores-p.
- Eventuais intervalos de confiança por bootstrap emparelhado, caso considerados pertinentes.

A interpretação dos coeficientes deve considerar a direção e a intensidade da associação, tendo em conta as diferentes escalas de interpretação dos dois métodos.

Uma correlação por postos nula não implica necessariamente independência, e uma associação estatística não implica causalidade.

### Principais funções R

- `summary(...)`
- `plot(...)`
- `rank(...)`
- `cor(..., method = "spearman")`
- `cor(..., method = "kendall")`
- `cor.test(..., method = "spearman", exact = FALSE, continuity = FALSE)`
- `cor.test(..., method = "kendall", exact = FALSE, continuity = FALSE)`

## 8. Síntese metodológica

| Questão | Avaliação dos pressupostos | Teste principal | Métodos alternativos ou complementares |
|---|---|---|---|
| Q1 | Independência e frequências esperadas | Binomial exato | Qui-quadrado de ajustamento e teste aproximado de proporções |
| Q2 | Normalidade, independência e dispersão | t de Welch | Mann-Whitney, como análise complementar |
| Q3 | Emparelhamento, simetria, diferenças nulas e empates | Wilcoxon sinalizado | — |
| Q4 | Independência e frequências esperadas | Fisher exato | — |
| Q5 | Escala das variáveis, independência entre pares e empates | Spearman | Kendall |
