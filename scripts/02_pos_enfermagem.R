library(tidyverse)

# === PAINEL DE CONTROLE ===
# Troque "2026_2" por "2026_1" (ou outro semestre) nos 3 caminhos abaixo.
arquivo_pre <- "data/pre_enfermagem_2026_2.csv"
arquivo_pos <- "data/pos_enfermagem_2026_2.csv"
diretorio_plots <- "plots/enfermagem/2026_2/pos/"
dir.create(diretorio_plots, recursive = TRUE, showWarnings = FALSE)
# ==========================

# 1. Coletando dados dos questionários Pré e Pós-Intervenção:
dadospre_sujos <- read.csv(arquivo_pre, na.strings = c("", "NA"))
dadospos_sujos <- read.csv(arquivo_pos, na.strings = c("", "NA"))

# 2. Limpeza dos dados pré:
dadospre <- dadospre_sujos %>% 
  rename(
    q1_bula = 2,
    q2_medico = 3,
    q3_dna = 4,
    q4_alergia = 5,
    q5_azar = 6,
    q6_conceito = 7
  ) %>% 
  mutate(fase = "Pré") 

# 3. Limpeza dos dados pós:
dadospos <- dadospos_sujos %>% 
  rename(
    q1_bula = 2,
    q2_medico = 3,
    q3_dna = 4,
    q4_alergia = 5,
    q5_azar = 6,
    q6_conceito = 7,
    # Adicionando as 3 questões novas do pós:
    q7_argumento = 8,
    q8_codeina = 9,
    q9_tpmt = 10
  ) %>% 
  mutate(fase = "Pós") 

# 4. Unindo os dois e preparando os dados da questão 1:
dados_completos <- bind_rows(dadospre, dadospos)
resumo_q1_comp <- dados_completos %>%
  filter(!is.na(q1_bula)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q1_bula) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100)

# 5. Gerando o Gráfico da questão 1:
ggplot(resumo_q1_comp, aes(x = as.factor(q1_bula), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "NÍVEL DE CONCORDÂNCIA",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "MITO DA BULA: Comparativo Pré e Pós-Intervenção",
    subtitle = "Seguir rigorosamente a dose padrão recomendada na bula é a melhor forma\nde garantir que nenhum paciente sofra intoxicação medicamentosa.",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "01_mito_bula.png"), width = 8, height = 5.5, dpi = 300)

# 6. Preparando dados e gerando o Gráfico da questão 2:
resumo_q2_comp <- dados_completos %>%
  filter(!is.na(q2_medico)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q2_medico) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100) 

ggplot(resumo_q2_comp, aes(x = as.factor(q2_medico), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "NÍVEL DE CONCORDÂNCIA",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "RESPONSABILIDADE DA ENFERMAGEM: Comparativo Pré e Pós",
    subtitle = "A investigação de riscos genéticos e reações a drogas é uma responsabilidade da equipe médica e\nfarmacêutica, cabendo à enfermagem apenas administrar a medicação prescrita.",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "02_responsabilidade_enfermagem.png"), width = 8, height = 5.5, dpi = 300)

# 7. Preparando dados e gerando o Gráfico da questão 3:
resumo_q3_comp <- dados_completos %>%
  filter(!is.na(q3_dna)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q3_dna) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100) 

ggplot(resumo_q3_comp, aes(x = as.factor(q3_dna), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "NÍVEL DE CONCORDÂNCIA",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "O VALOR DA ANAMNESE: Histórico familiar vs. Teste de DNA",
    subtitle = "Apenas o teste de DNA laboratorial serve para identificar riscos farmacogenéticos.\nPerguntas sobre o histórico familiar do paciente ajudam pouco nesse sentido.",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "03_valor_anamnese.png"), width = 8, height = 5.5, dpi = 300)

# 8. Preparando dados e gerando o Gráfico da questão 4:
resumo_q4_comp <- dados_completos %>%
  filter(!is.na(q4_alergia)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q4_alergia) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100) 

ggplot(resumo_q4_comp, aes(x = as.factor(q4_alergia), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "NÍVEL DE CONCORDÂNCIA",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "ALERGIA OU METABOLISMO? A visão da turma sobre reações iniciais",
    subtitle = "Quando um paciente tem uma reação muito forte a um medicamento logo na primeira dose,\nquase sempre é porque ele tem alergia àquela substância",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "04_alergia_ou_metabolismo.png"), width = 8, height = 5.5, dpi = 300)

# 9. Preparando dados e gerando o Gráfico da questão 5:
resumo_q5_comp <- dados_completos %>%
  filter(!is.na(q5_azar)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q5_azar) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100) 

ggplot(resumo_q5_comp, aes(x = as.factor(q5_azar), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "NÍVEL DE CONCORDÂNCIA",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "AZAR OU GENÉTICA? A visão da turma sobre intoxicações severas",
    subtitle = "Reações adversas graves a medicamentos (como uma intoxicação severa) são quase\nsempre eventos imprevisíveis e inevitáveis, uma questão de azar do paciente.",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "05_azar_ou_genetica.png"), width = 8, height = 5.5, dpi = 300)

# 10. Preparando dados e gerando o Gráfico da questão 6:
resumo_q6_comp <- dados_completos %>%
  filter(!is.na(q6_conceito)) %>%
  mutate(fase = factor(fase, levels = c("Pré", "Pós"))) %>% 
  group_by(fase, q6_conceito) %>%
  count() %>%
  group_by(fase) %>% 
  mutate(porcentagem = n / sum(n) * 100) 

ggplot(resumo_q6_comp, aes(x = as.factor(q6_conceito), y = porcentagem, fill = fase)) +
  geom_col(position = position_dodge(preserve = "single")) + 
  scale_fill_manual(values = c("Pré" = "darkred", "Pós" = "darkgreen")) +
  theme_minimal() +
  labs(
    x = "",
    y = "PORCENTAGEM DE ALUNOS (%)",
    title = "O QUE A FARMACOGENÉTICA ESTUDA?",
    subtitle = "A farmacogenética estuda principalmente:",
    fill = "Momento"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 4,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15)))

ggsave(paste0(diretorio_plots, "06_escopo_estudo.png"), width = 9, height = 6, dpi = 300)

# 11. Gráficos para questões exclusivas do formulário Pós:

# 11.1: Questão da codeína:
resumo_q8_pos <- dadospos %>%
  filter(!is.na(q8_codeina)) %>%
  count(q8_codeina) %>%
  mutate(porcentagem = n / sum(n) * 100)

ggplot(resumo_q8_pos, aes(x = as.factor(q8_codeina), y = porcentagem)) +
  geom_col(fill = "darkgreen") + 
  scale_x_discrete(labels = function(x) str_wrap(x, width = 30)) +
  theme_minimal() +
  labs(
    x = "RESPOSTA DOS ALUNOS",
    y = "PORCENTAGEM (%)",
    title = "EFICÁCIA DO GD: O Caso Prático da Codeína",
    subtitle = "Se um paciente for 'Metabolizador Ultrarrápido' para CYP2D6,\no que acontece com a dose padrão?"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")),
            vjust = -0.5,
            size = 4.5,
            fontface = "bold") +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2))) 

ggsave(paste0(diretorio_plots, "07_pos_caso_codeina.png"), width = 8, height = 5.5, dpi = 300)

# 11.2: Questão da TPMT:
resumo_q9_pos <- dadospos %>%
  filter(!is.na(q9_tpmt)) %>%
  count(q9_tpmt) %>%
  mutate(porcentagem = n / sum(n) * 100)

ggplot(resumo_q9_pos, aes(x = as.factor(q9_tpmt), y = porcentagem)) +
  geom_col(fill = "darkgreen") + 
  scale_x_discrete(labels = function(x) str_wrap(x, width = 35)) +
  theme_minimal() +
  theme(
    plot.title.position = "plot",
    plot.margin = margin(10, 20, 10, 10)
  ) +
  labs(
    x = "", 
    y = "PORCENTAGEM DOS ALUNOS (%)",
    title = "EFICÁCIA DO GD: Conduta Clínica na Leucemia (TPMT)",
    subtitle = "Qual a conduta de segurança correta para pacientes com deficiência de TPMT?"
  ) +
  geom_text(aes(label = paste0(round(porcentagem, 1), "%")), 
            hjust = -0.2, 
            size = 4.5, 
            fontface = "bold") +
  scale_y_continuous(breaks = seq(0, 100, 25), expand = expansion(mult = c(0, 0.2))) +
  coord_flip()

ggsave(paste0(diretorio_plots, "08_pos_caso_tpmt.png"), width = 9, height = 5, dpi = 300)
