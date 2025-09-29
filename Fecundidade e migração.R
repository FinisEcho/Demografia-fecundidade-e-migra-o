# ==============================================================================
# SCRIPT RSTUDIO - CÁLCULO DAS TAXAS DE MIGRAÇÃO (Acre e Paraíba)
# Período: 2017-2022 (População de 5 anos ou mais)
#
# NOTA: Os valores de Emigração e População (5+) foram consolidados
# através de diferentes fontes do Censo 2022 do IBGE, pois a Tabela 10159
# fornecida estava incompleta (faltando as linhas de saída e população total).
# O fluxo Acre -> Paraíba (M_ij) é uma estimativa de 100.
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. DADOS DE ENTRADA (CONSOLIDADOS DO CENSO 2022)
# ------------------------------------------------------------------------------

# Constante (k)
K <- 1000

# DADOS DO ESTADO DE ORIGEM (i = Acre)
ESTADO_i <- "Acre (AC)" 
P_i_2022 <- 756299   # População 5 anos ou mais (Estimativa: Pop Total - Pop 0-4)
M_ponto_i <- 10226    # Imigração Interna Total no Acre (M_.i)
M_i_ponto <- 33970    # Emigração Interna Total do Acre (M_i.)

# DADOS DO ESTADO DE DESTINO (j = Paraíba)
ESTADO_j <- "Paraíba (PB)"
P_j_2022 <- 3698930  # População 5 anos ou mais (Estimativa: Pop Total - Pop 0-4)
M_ponto_j <- 119695   # Imigração Interna Total na Paraíba (M_.j)
M_j_ponto <- 88743    # Emigração Interna Total da Paraíba (M_j.)

# FLUXOS ESPECÍFICOS (para as Correntes Migratórias)
M_ij <- 1675        # Migrantes AC -> PB (Estimativa)
M_ji <- 30          # Migrantes PB -> AC (Extraído do arquivo)

# ------------------------------------------------------------------------------
# 2. CÁLCULO DOS DENOMINADORES
# ------------------------------------------------------------------------------

# DENOMINADOR BASE SIMPLES (Para Exercícios 1 a 5 - Base solicitada na p. 67)
# Fórmula: P_i,t+n - 0.5 * (M_.i + M_i.)
DENOM_SIMPLES_i <- P_i_2022 - 0.5 * (M_ponto_i + M_i_ponto)

# BASES AJUSTADAS COMPLETAS (Para o Denominador do Exercício 6 - Eq. 5, p. 47)
# Fórmula: P_x,t+n - M_.x + M_x.
BASE_AJUSTADA_i <- P_i_2022 - M_ponto_i + M_i_ponto
BASE_AJUSTADA_j <- P_j_2022 - M_ponto_j + M_j_ponto

# DENOMINADOR COMPLEXO (Para o Exercício 6)
DENOM_COMPLEXO_ij <- 0.5 * BASE_AJUSTADA_i + 0.5 * BASE_AJUSTADA_j


# ------------------------------------------------------------------------------
# 3. CÁLCULO DOS EXERCÍCIOS (RELATÓRIO 3)
# ------------------------------------------------------------------------------

# EXERCÍCIOS 1 a 4 (Base: DENOM_SIMPLES_i)

# 1) Taxa de Migração Bruta (Migração Total)
# Fórmula: (M_.i + M_i.) / DENOM_SIMPLES_i * K
Taxa_Bruta <- ((M_ponto_i + M_i_ponto) / DENOM_SIMPLES_i) * K

# 2) Taxa de Imigração Interna
# Fórmula: M_.i / DENOM_SIMPLES_i * K
Taxa_Imigracao_Interna <- (M_ponto_i / DENOM_SIMPLES_i) * K

# 3) Taxa de Emigração Interna
# Fórmula: M_i. / DENOM_SIMPLES_i * K
Taxa_Emigracao_Interna <- (M_i_ponto / DENOM_SIMPLES_i) * K

# 4) Taxa de Migração Líquida
# Fórmula: (M_.i - M_i.) / DENOM_SIMPLES_i * K
Taxa_Liquida_Estado_i <- ((M_ponto_i - M_i_ponto) / DENOM_SIMPLES_i) * K

# EXERCÍCIOS 5 e 6 (Correntes Migratórias com a Paraíba)

# 5) Taxa de Corrente Migratória (m_ij: Acre -> Paraíba)
# Usando a Base Simples do Estado de Origem (Acre)
Taxa_Corrente_ij <- (M_ij / DENOM_SIMPLES_i) * K

# 6) Taxa de Corrente Migratória Líquida (m_(ij-ji): Acre e Paraíba)
# Usando o Denominador Complexo (Base Média Ajustada)
Taxa_Corrente_Liquida_ij <- ((M_ij - M_ji) / DENOM_COMPLEXO_ij) * K


# ------------------------------------------------------------------------------
# 4. EXIBIÇÃO DOS RESULTADOS
# ------------------------------------------------------------------------------


cat("RESULTADOS DOS CÁLCULOS DE MIGRAÇÃO INTERNA (2017-2022) \n")
cat("Estado (i):", ESTADO_i, "| Estado (j):", ESTADO_j, "\n")


cat("TAXAS PARA O ESTADO DO ACRE (i): [Base: População Ajustada do Acre]\n")
cat("1) Taxa de Migração Bruta (Total):", round(Taxa_Bruta, 2), "por 1000\n")
cat("2) Taxa de Imigração Interna:", round(Taxa_Imigracao_Interna, 2), "por 1000\n")
cat("3) Taxa de Emigração Interna:", round(Taxa_Emigracao_Interna, 2), "por 1000\n")
cat("4) Taxa de Migração Líquida (Saldo):", round(Taxa_Liquida_Estado_i, 2), "por 1000\n")

cat("TAXAS DE CORRENTE MIGRATÓRIA ENTRE AC e PB:\n")
cat("5) Taxa de Corrente Migratória (AC -> PB):", round(Taxa_Corrente_ij, 2), "por 1000\n")
cat("6) Taxa de Corrente Migratória Líquida (AC/PB):", round(Taxa_Corrente_Liquida_ij, 2), "por 1000\n")

