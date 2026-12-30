# Pharmacogenetics Health Education Analysis
![UFMG](https://img.shields.io/badge/INSTITUTION-UFMG-B20000?style=for-the-badge&logo=school)
![Focus](https://img.shields.io/badge/FOCUS-PHARMACOGENETICS-blue?style=for-the-badge&logo=dna)
![Status](https://img.shields.io/badge/STATUS-ACTIVE%20RESEARCH%20PROJECT-orange?style=for-the-badge)

> **Data-driven analysis of pharmacogenetics education impact. | Projeto de análise de dados e impacto educacional em farmacogenética para estudantes da área da saúde (UFMG).**

🇺🇸 *[Read this in English](README_EN.md)*

---

## ⌛ Status do Projeto & Ciclos Analíticos

### Em Andamento
> **Farmácia 2026/2 ⏳**
> *Coleta pré-intervenção, intervenção completa (Aula + GD) e coleta pós-intervenção finalizadas. Etapa pendente: tratamento dos dados (ETL), análise comparativa e geração dos gráficos em R.*

### Concluídos
> **Enfermagem 2026 (Consolidado: 2026/1 + 2026/2) ✅**
> *Análise consolidada das duas turmas de 2026 finalizada, reunindo os comparativos pré e pós-intervenção e os casos clínicos em uma visão anual unificada.*
>
> **Enfermagem 2026/2 ✅**
> *Coleta pré-intervenção, Grupo de Discussão (GD), coleta pós-intervenção, tratamento em R (ETL) e análise comparativa finalizados.*
>
> **Enfermagem 2026/1 ✅**
> *Aplicação do questionário pré-intervenção, Grupo de Discussão (GD), coleta pós-intervenção e análise comparativa finalizados.*
>
> **Biomedicina 2026/1 ✅**
> *Coleta pré e pós-intervenção concluídas. Intervenção realizada apenas com Aula Teórica Expositiva (sem GD), atuando como grupo controle metodológico para as demais turmas.*

---

Este projeto tem o objetivo de avaliar o conhecimento de estudantes da área da saúde sobre farmacogenética e medir o impacto de intervenções educativas baseadas em dados clínicos, utilizando uma abordagem estruturada de análise de dados e estatística descritiva.

## 📌 Objetivo
Identificar e analisar, por meio de dados, lacunas na formação acadêmica sobre genética e farmacogenética, avaliando quantitativamente se uma intervenção educacional melhora o entendimento dos estudantes sobre a segurança do paciente e a tomada de decisão clínica.

## ⚠️ O Problema (Baseado na Literatura Científica)
Estudos recentes apontam que a defasagem no ensino de medicina de precisão não é um problema isolado, mas uma falha sistêmica na formação de toda a equipe multidisciplinar de saúde. Profissionais apresentam baixa confiança na interpretação de testes genéticos e na aplicação da farmacogenética na prática. A formação acadêmica tradicional ainda oferece pouca preparação para lidar com essas informações, o que impacta diretamente a prevenção de reações adversas e a segurança do paciente.

> *Fonte: Análise bibliográfica estruturada de 17 artigos científicos ([ver pasta /docs](./docs)).*

## 🏆 Principais Resultados (Data Insights - Enfermagem 2026 | Consolidado)

A análise consolidada reuniu os dados das turmas de Enfermagem dos dois semestres de 2026 (**2026/1 + 2026/2**; **N pré = 56** e **N pós = 48**, com **n = 47** válidos na Q3 por 1 não resposta em 2026/2), permitindo uma visão ampliada dos resultados e das principais tendências observadas após as intervenções educativas (Aula + Grupo de Discussão).

- **Avanço na Compreensão da Segurança Medicamentosa:** A concordância com o mito da dose padrão recomendada em bula (respostas 4–5) diminuiu de **85,7%** para **39,6%**, enquanto a discordância (respostas 1–2) aumentou de **10,7%** para **58,3%**.
- **Maior Reconhecimento da Participação Multiprofissional:** A discordância com a ideia de que a enfermagem não teria responsabilidade na investigação de riscos farmacogenéticos aumentou de **75,0%** para **81,3%**, embora a resposta 5 tenha subido de **7,1%** para **14,6%** no pós-intervenção.
- **Valorização do Histórico Familiar (Q3):** Na questão sobre a utilidade complementar da anamnese frente ao teste de DNA (**n = 47** válidos no pós por 1 não resposta em 2026/2), a discordância com a afirmação incorreta (respostas 1–2) subiu de **78,6%** para **85,1%**, enquanto a concordância (4–5) caiu de **12,5%** para **8,5%** e a neutralidade (3) passou de **8,9%** para **6,4%** — evolução discreta, esperada pela base prévia já elevada.
- **Compreensão dos Mecanismos de Reações Adversas:** A discordância com a associação entre reações medicamentosas intensas e alergias aumentou de **33,9%** para **62,5%**. Também foi observado aumento da discordância com a ideia de que reações adversas graves seriam inevitáveis, passando de **80,4%** para **89,6%**.
- **Conhecimento Conceitual Consolidado:** A questão sobre o conceito fundamental de farmacogenética apresentou **100%** de acertos tanto no pré (**56/56**) quanto no pós-intervenção (**48/48**), demonstrando familiaridade prévia com a definição (efeito teto, sem margem para medir ganho adicional).
- **Retenção e Aplicação Clínica:** Nos casos práticos apresentados exclusivamente no pós-intervenção, **91,7%** (**44/48**) dos estudantes identificaram corretamente o risco de toxicidade relacionado ao metabolismo ultrarrápido da codeína pelo `CYP2D6`, enquanto **95,8%** (**46/48**) reconheceram a conduta adequada diante da deficiência de `TPMT`.

<p>
  <img src="./plots/enfermagem/2026_geral/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_geral/pos/04_alergia_ou_metabolismo.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_geral/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_geral/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

De maneira geral, os resultados consolidados demonstram uma evolução favorável na compreensão de diferentes aspectos da farmacogenética, especialmente na segurança medicamentosa, na identificação de riscos individuais e na aplicação de conhecimentos a situações clínicas. Entretanto, as diferenças entre os semestres e a permanência de algumas concepções equivocadas reforçam a importância de estratégias educativas contínuas e do aprofundamento da farmacogenética na formação dos profissionais de saúde.

> **Nota metodológica:** As questões 1 a 5 utilizaram escala Likert de 1 (*discordo totalmente*) a 5 (*concordo totalmente*) com afirmações propositalmente incorretas — portanto, respostas 1–2 indicam compreensão adequada e redução de 4–5 indica melhora. As questões 1 a 6 permitiram a comparação entre pré e pós-intervenção (com **n = 47** respostas válidas na Q3 do pós por 1 não resposta em 2026/2). O menor tamanho amostral de 2026/2 reflete o número reduzido de alunos matriculados na turma, e não menor adesão. A evolução não foi uniforme entre os semestres — houve ajustes no formato do GD em 2026/2, persistência parcial do mito na Q1 e aumento pontual da resposta 5 na Q2 (em ambos os semestres) e na Q4 (em 2026/2), compatível com possível leitura invertida da escala Likert em enunciados negativos. As questões 7 e 8 foram aplicadas exclusivamente no pós-intervenção e representam indicadores de aplicação prática do conhecimento, não medidas diretas de evolução entre os dois momentos.

<details>
<summary><b>📂 Ver resultados e gráficos individuais por semestre (2026/1 e 2026/2)</b></summary>

### Enfermagem 2026/1 (`n pré = 34 | n pós = 29`)

A análise dos dados da turma de Enfermagem de 2026/1, após a intervenção educativa completa (Aula + Grupo de Discussão), demonstrou mudanças favoráveis na compreensão de diferentes conceitos relacionados à farmacogenética e à segurança medicamentosa. Os resultados destacaram a revisão de concepções equivocadas, o reconhecimento da individualização terapêutica e a aplicação de conhecimentos a situações clínicas.

- **Desconstrução do Mito da Bula:** A concordância com a ideia de que seguir a dose padrão recomendada em bula seria suficiente para evitar intoxicações caiu de **88,2%** para **31,0%**. A discordância com essa afirmação incorreta aumentou de **5,9%** para **65,5%**, indicando maior reconhecimento da necessidade de individualizar a terapia medicamentosa.
- **Reconhecimento do Papel da Enfermagem:** A discordância com a ideia de que a investigação de riscos genéticos seria responsabilidade exclusiva das equipes médica e farmacêutica aumentou de **82,4%** para **86,2%**, reforçando a participação da enfermagem na identificação de riscos e na promoção da segurança do paciente.
- **Reações Adversas e Alergias:** A discordância com a associação automática entre reações medicamentosas intensas e alergias aumentou de **26,5%** para **58,6%**, demonstrando uma evolução na compreensão dos diferentes mecanismos envolvidos nas reações adversas.
- **Aplicação Clínica:** Os estudantes apresentaram excelente desempenho nos casos práticos do pós-intervenção: **100%** (**29/29**) identificaram corretamente o risco de toxicidade associado ao metabolismo ultrarrápido da codeína pelo `CYP2D6`, enquanto **93,1%** (**27/29**) reconheceram a necessidade de redução expressiva da dose em pacientes com deficiência de `TPMT`.

<p>
  <img src="./plots/enfermagem/2026_1/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_1/pos/04_alergia_ou_metabolismo.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_1/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_1/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

### Enfermagem 2026/2 (`n pré = 22 | n pós = 19; Q3 pós: n = 18`)

Na turma de Enfermagem de 2026/2, a intervenção educativa também foi realizada por meio de Aula Teórica e Grupo de Discussão (GD). Os resultados demonstraram avanços em diferentes aspectos do conhecimento, embora algumas concepções equivocadas tenham permanecido, evidenciando oportunidades para o aprofundamento dos conteúdos.

- **Segurança Medicamentosa:** A concordância com o mito de que a dose padrão da bula seria suficiente para prevenir intoxicações diminuiu de **81,8%** para **52,6%**. Apesar da redução, mais da metade dos participantes ainda concordava com a afirmação incorreta no pós-intervenção, indicando uma lacuna importante.
- **Prevenção de Reações Adversas:** A discordância com a ideia de que reações adversas graves seriam quase sempre imprevisíveis e inevitáveis aumentou de **68,2%** para **94,7%**, representando uma das mudanças mais expressivas da turma.
- **Histórico Familiar:** A discordância com a afirmação de que apenas testes de DNA seriam úteis para identificar riscos farmacogenéticos permaneceu praticamente estável, passando de **72,7%** para **72,2%** (**n = 18** válidos no pós). O resultado demonstra a importância de reforçar a utilização complementar do histórico familiar na avaliação clínica.
- **Aplicação Clínica:** No caso da codeína, **78,9%** (**15/19**) dos estudantes identificaram corretamente o risco de toxicidade associado ao metabolismo ultrarrápido pelo `CYP2D6` (os **21,1%** restantes confundiram com eliminação acelerada sem efeito). Já no caso da deficiência de `TPMT`, o percentual de acertos foi de **100%** (**19/19**), demonstrando excelente reconhecimento da necessidade de individualização terapêutica.

<p>
  <img src="./plots/enfermagem/2026_2/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_2/pos/05_azar_ou_genetica.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_2/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_2/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

</details>

## 🏆 Principais Resultados (Data Insights - Biomedicina 2026/1)
Na turma de Biomedicina, a intervenção foi realizada exclusivamente através de uma **Aula Teórica** sobre farmacogenética, sem a aplicação do Grupo de Discussão (GD) prático. Os dados demonstraram que a base expositiva isolada já possui um impacto estatístico significativo na correção de erros conceituais (Grupo Controle):

- **O Fim do "Muro da Prudência":** Na baseline, **38,9%** da turma de Biomedicina optou pelo nível "Neutro" quando questionada se intoxicações seriam sempre alergias. Após a aula teórica, a indecisão despencou para **0%**, com a grande maioria (**70,6%**) assumindo a discordância total.
  ![Alergia ou Metabolismo](./plots/biomedicina/pos/04_alergia_ou_metabolismo.png)

- **Pulverização do Mito da Bula:** A confiança no senso comum de que a "dose padrão salva a todos" foi erradicada. A turma saltou de respostas pulverizadas para um bloco sólido de **82,4%** de discordância total no pós-intervenção.
  ![Mito da Bula](./plots/biomedicina/pos/01_mito_bula.png)

- **Empoderamento Profissional:** A discordância total de que os riscos genéticos são de responsabilidade "exclusiva da equipe médica" saltou de **72,2%** para **94,1%**, consolidando a compreensão do biomédico sobre a importância da sua responsabilidade técnica nos laudos.
  ![Papel do Biomédico](./plots/biomedicina/pos/02_responsabilidade_biomedicina.png)

## 🛠️ Tech Stack e Ferramentas
Este projeto utiliza programação estatística orientada a dados para extrair insights diretamente das bases de respostas:
* **Coleta de Dados:** Google Forms (Questionários estruturados em escala Likert).
* **Linguagem Principal:** `R`
* **Limpeza e Manipulação (ETL):** `dplyr` / `tidyr` (Pacote `tidyverse` para união de bases, renomeação de variáveis e fatoração).
* **Visualização de Dados:** `ggplot2` (Geração de gráficos comparativos com foco em *storytelling* em saúde e exportação automatizada).

## 📕 Metodologia do Pipeline de Intervenção
1. **Revisão Bibliográfica:** Análise de literatura para identificação de lacunas genéticas.
2. **Coleta de Baseline (Pré):** Questionário estruturado antes da intervenção.
3. **Intervenção Educativa:** Aula expositiva abordando fundamentos de farmacogenética.
4. **Aplicação Prática (GD):** Sessões de Grupos de Discussão voltadas a casos clínicos (aplicado em Enfermagem e Farmácia; omitido em Biomedicina como grupo controle de método).
5. **Coleta de Validação (Pós):** Novo questionário anônimo para comparação pré e pós-intervenção e medição de impacto.
6. **Análise Estatística em R:** Scripts para limpar (ETL), cruzar dados e modelar visualizações comparativas das turmas.

## 🧱 Estrutura do Repositório
* [**`/docs`**](./docs): Revisão bibliográfica, recortes de artigos e planejamento das intervenções.
* [**`/data`**](./data): Bases de dados anonimizadas em `.csv` organizadas por curso, ciclo e versão consolidada.
* [**`/scripts`**](./scripts): Código completo em `R` contendo o pipeline unificado de ETL e geração de gráficos.
* [**`/plots`**](./plots): Gráficos exportados em alta resolução, organizados por curso, ciclo (`2026_1`, `2026_2`, `2026_geral`) e fase (`pre`, `pos`).

## ▶️ Reprodutibilidade e Execução
Este projeto foi desenhado utilizando boas práticas de *pathing* relativo no RStudio. Para rodar o pipeline analítico localmente:

1. Realize o clone ou o download (ZIP) da estrutura completa do repositório para garantir que a hierarquia das subpastas fique preservada.
2. Abra o RStudio via `File > New Project > Existing Directory` na raiz da pasta descompactada.
3. Abra o script desejado na pasta `/scripts` (ex: `02_pos_enfermagem.R` para os comparativos pré/pós da Enfermagem, ou `01_pre_enfermagem.R` para a linha de base).
4. Confira os caminhos de entrada e saída no **Painel de Controle** no topo do script (para alternar entre `2026_1`, `2026_2` e a base consolidada `2026`).
5. Execute o código (`Ctrl + A` e `Run`). O pipeline em R acessará os arquivos em `/data` e salvará os gráficos diretamente na subpasta correspondente em `/plots`.

> **Escalabilidade Analítica:** O código foi projetado de forma modular. Para analisar um novo semestre, basta adicionar a nova base `.csv` em `/data` e atualizar as variáveis de entrada no Painel de Controle, preservando toda a lógica de tratamento e visualização.

---
*Projeto de Extensão em Farmacogenética - Universidade Federal de Minas Gerais (UFMG)*

---

**Por Inácio Vieira** *Estudante de Enfermagem na Universidade Federal de Minas Gerais (UFMG) | Iniciando em Análise de Dados em Saúde* [LinkedIn](https://www.linkedin.com/in/inaciosantosvieira/)
**Professor Orientador:** Prof. Marcelo Rizzatti Luizon [Lattes](http://lattes.cnpq.br/1264026443614775)
