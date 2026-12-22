# Trabalhos de Inferência Estatística

## Municípios Portugueses

### Instruções gerais

Realizem o trabalho em grupos de três alunos.

Todos os elementos do grupo devem participar na apresentação oral, que inclui uma componente de avaliação individual.

Cada grupo dispõe de 12 minutos para a apresentação.

Cada grupo realiza a versão correspondente ao seu número (grupo 1, V01; grupo 2, V02; e assim sucessivamente até V20). Cada versão tem uma amostra própria de 120 municípios e indica as variáveis a analisar.

Ver o número do grupo em `Grupos_LCD` ou `Grupos_LEAP`.

Utilize o ficheiro `Base_PORDATA_Municipios_TG.xlsx`.

Na folha `Amostras`, selecione o código da versão do grupo. Faça a junção com a folha `Dados` pela coluna `id_municipio` e analise apenas os 120 municípios selecionados.

A unidade de análise é o município. Os indicadores demográficos referem-se a 2025, os rácios comparativos a 2021 e 2025, e o ganho médio mensal a 2023. O ganho médio mensal diz respeito aos trabalhadores por conta de outrem, não ao rendimento de todos os residentes. Os rácios de envelhecimento medem idosos por jovem; os de sustentabilidade medem pessoas dos 15 aos 64 anos por idoso. As percentagens no ficheiro estão na escala de 0 a 100.

Em cada questão, apresente uma resposta fundamentada: identificação das variáveis, estatísticas descritivas, representação gráfica adequada, hipóteses quando aplicável, justificação da abordagem e dos seus pressupostos, estimativas e medidas de incerteza pertinentes, resultados numéricos e conclusão no contexto do problema. Adote 5% como nível de significância e 95% como nível de confiança. As questões são exercícios separados; evite apresentar a reunião dos resultados como uma única conclusão confirmatória sem discutir a multiplicidade.

Considere a inferência sob um modelo de superpopulação municipal, assumindo observações independentes e representativas para efeitos do exercício. Não interprete os resultados como inferência sobre residentes individuais. A base completa contém os 308 municípios.

Nas questões sobre dois anos, mantenha o emparelhamento por município. Nas questões de associação entre categorias, apresente contagens de municípios.

Entregue o relatório e um script R que reproduza todas as tabelas, gráficos e resultados. O script deve identificar a versão e ler os dados do Excel, sem transcrição manual dos valores.

## Versão V03 — Ganho, envelhecimento e crescimento

### Amostra

120 municípios com o código `V03` na folha `Amostras`.

### Questão 1 — Proporção de municípios

Estime a proporção de municípios cujo ganho médio mensal é igual ou superior a 1 400 euros e apresente um intervalo de confiança de 95%. Teste se essa proporção difere de 50%. Utilize `ganho_1400`. Explique o significado do indicador e da unidade de análise.

### Questão 2 — Comparação de médias

Compare a variação populacional de 2021 a 2025 entre os municípios com pelo menos 25% de residentes com 65 ou mais anos e os restantes municípios. Estime a diferença entre as médias, tomando o primeiro grupo menos o segundo, e apresente um intervalo de confiança de 95%. Teste se as médias diferem. Avalie os pressupostos sem impor igualdade de variâncias. Utilize `variacao_pop_2021_2025_pct` e `idosos_25`.

### Questão 3 — Mudança entre 2021 e 2025

Avalie se ocorreu uma mudança sistemática no rácio de sustentabilidade potencial entre 2021 e 2025. Calcule a diferença 2025 menos 2021 para cada município. Descreva a distribuição das diferenças e avalie se houve um deslocamento de localização com um método baseado em postos, sem assumir normalidade. Utilize `sustentabilidade_2021` e `sustentabilidade_2025`.

### Questão 4 — Associação entre categorias

Avalie se ter ganho médio mensal igual ou superior a 1 400 euros está associado à presença de pelo menos 25% de residentes com 65 ou mais anos. Tenha em conta que os dois indicadores se referem a anos diferentes. Utilize `ganho_1400` e `idosos_25`.

### Questão 5 — Associação por ordenação

Os municípios com maior ganho médio mensal tendem a ocupar posições mais elevadas ou mais baixas na ordenação pela variação populacional? Apresente um gráfico de dispersão. Use os postos das observações para avaliar a direção e a intensidade da associação e testar a ausência de associação monótona. Utilize `ganho_mensal_2023_eur` e `variacao_pop_2021_2025_pct`.
