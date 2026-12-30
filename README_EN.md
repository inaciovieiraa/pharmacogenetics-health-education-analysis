# Pharmacogenetics Health Education Analysis
![UFMG](https://img.shields.io/badge/INSTITUTION-UFMG-B20000?style=for-the-badge&logo=school)
![Focus](https://img.shields.io/badge/FOCUS-PHARMACOGENETICS-blue?style=for-the-badge&logo=dna)
![Status](https://img.shields.io/badge/STATUS-ACTIVE%20RESEARCH%20PROJECT-orange?style=for-the-badge)

> **Data-driven analysis of pharmacogenetics education impact. | Data analysis and educational impact project in pharmacogenetics for healthcare students (UFMG).**

🇧🇷 *[Leia em Português](README.md)*

---

## ⌛ Project Status & Analytical Cycles

### In Progress
> **Pharmacy 2026/2 ⏳**
> *Pre-intervention collection, full intervention (Lecture + DG), and post-intervention collection completed. Pending step: data processing (ETL), comparative analysis, and chart generation in R.*

### Completed
> **Nursing 2026 (Consolidated: 2026/1 + 2026/2) ✅**
> *Consolidated analysis of both 2026 cohorts completed, combining the pre- and post-intervention comparisons and clinical cases into a unified annual overview.*
>
> **Nursing 2026/2 ✅**
> *Pre-intervention collection, Discussion Group (DG), post-intervention collection, data processing in R (ETL), and comparative analysis completed.*
>
> **Nursing 2026/1 ✅**
> *Pre-intervention questionnaire, Discussion Group (DG), post-intervention collection, and comparative analysis completed.*
>
> **Biomedicine 2026/1 ✅**
> *Pre- and post-intervention collections completed. Intervention conducted solely with a Theoretical Lecture (no DG), serving as a methodological control group for the other cohorts.*

---

This project aims to evaluate healthcare students' knowledge of pharmacogenetics and measure the impact of educational interventions based on clinical data, using a structured approach to data analysis and descriptive statistics.

## 📌 Objective
To identify and analyze, through data, gaps in academic training in genetics and pharmacogenetics, quantitatively assessing whether an educational intervention improves students' understanding of patient safety and clinical decision-making.

## ⚠️ The Problem (Based on Scientific Literature)
Recent studies indicate that the gap in precision medicine education is not an isolated issue, but a systemic flaw in the training of the entire multidisciplinary healthcare team. Professionals report low confidence in interpreting genetic tests and applying pharmacogenetics in practice. Traditional academic training still provides limited preparation to handle this information, which directly impacts adverse drug reaction prevention and patient safety.

> *Source: Structured literature review of 17 scientific articles ([see /docs folder](./docs)).*

## 🏆 Key Results (Data Insights - Nursing 2026 | Consolidated)

The consolidated analysis combined data from the Nursing cohorts across both semesters of 2026 (**2026/1 + 2026/2**; **pre N = 56** and **post N = 48**, with **n = 47** valid responses on Q3 due to 1 non-response in 2026/2), providing a broader view of the results and main trends observed following the educational interventions (Lecture + Discussion Group).

- **Advancement in Medication Safety Understanding:** Agreement with the myth of the standard package-insert dose (responses 4–5) decreased from **85.7%** to **39.6%**, while disagreement (responses 1–2) increased from **10.7%** to **58.3%**.
- **Greater Recognition of Multidisciplinary Participation:** Disagreement with the idea that nursing would have no responsibility in investigating pharmacogenetic risks increased from **75.0%** to **81.3%**, although response 5 rose from **7.1%** to **14.6%** post-intervention.
- **Value of Family History (Q3):** On the question regarding the complementary usefulness of clinical history (anamnesis) alongside DNA testing (**n = 47** valid post-intervention due to 1 non-response in 2026/2), disagreement with the incorrect statement (responses 1–2) rose from **78.6%** to **85.1%**, while agreement (4–5) fell from **12.5%** to **8.5%** and neutrality (3) shifted from **8.9%** to **6.4%** — a modest progression, expected given the already high baseline.
- **Understanding of Adverse Reaction Mechanisms:** Disagreement with the association between severe drug reactions and allergies increased from **33.9%** to **62.5%**. An increase was also observed in disagreement with the idea that severe adverse reactions would be inevitable, rising from **80.4%** to **89.6%**.
- **Consolidated Conceptual Knowledge:** The question on the fundamental concept of pharmacogenetics showed **100%** accuracy both pre- (**56/56**) and post-intervention (**48/48**), demonstrating prior familiarity with the definition (ceiling effect, with no room to measure additional gain).
- **Retention and Clinical Application:** In the practical cases presented exclusively post-intervention, **91.7%** (**44/48**) of students correctly identified the toxicity risk related to ultrarapid metabolism of codeine by `CYP2D6`, while **95.8%** (**46/48**) recognized the appropriate management for `TPMT` deficiency.

<p>
  <img src="./plots/enfermagem/2026_geral/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_geral/pos/04_alergia_ou_metabolismo.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_geral/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_geral/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

Overall, the consolidated results demonstrate favorable progress in understanding different aspects of pharmacogenetics, particularly medication safety, identification of individual risks, and application of knowledge to clinical situations. However, the differences between semesters and the persistence of some misconceptions reinforce the importance of continuous educational strategies and deeper coverage of pharmacogenetics in healthcare professionals' training.

> **Methodological note:** Questions 1 through 5 used a Likert scale from 1 (*strongly disagree*) to 5 (*strongly agree*) with intentionally incorrect statements — therefore, responses 1–2 indicate adequate understanding and a reduction in 4–5 indicates improvement. Questions 1 through 6 allowed comparison between pre- and post-intervention (with **n = 47** valid responses on post Q3 due to 1 non-response in 2026/2). The smaller sample size in 2026/2 reflects the smaller number of students enrolled in the cohort, rather than lower adherence. Progress was not uniform across semesters — adjustments were made to the DG format in 2026/2, the myth partially persisted on Q1, and there was a localized increase in response 5 on Q2 (in both semesters) and on Q4 (in 2026/2), compatible with possible inverted reading of the Likert scale on negatively worded statements. Questions 7 and 8 were administered exclusively post-intervention and represent indicators of practical application of knowledge, not direct measures of change between the two time points.

<details>
<summary><b>📂 View individual results and charts by semester (2026/1 and 2026/2)</b></summary>

### Nursing 2026/1 (`pre n = 34 | post n = 29`)

Analysis of data from the 2026/1 Nursing cohort, following the full educational intervention (Lecture + Discussion Group), demonstrated favorable shifts in the understanding of different concepts related to pharmacogenetics and medication safety. The results highlighted the revision of misconceptions, recognition of individualized therapy, and application of knowledge to clinical scenarios.

- **Deconstruction of the Package-Insert Myth:** Agreement with the idea that following the standard dose recommended in the package insert would be sufficient to avoid intoxication dropped from **88.2%** to **31.0%**. Disagreement with this incorrect statement increased from **5.9%** to **65.5%**, indicating greater recognition of the need to individualize drug therapy.
- **Recognition of the Role of Nursing:** Disagreement with the idea that investigating genetic risks would be the exclusive responsibility of medical and pharmacy teams increased from **82.4%** to **86.2%**, reinforcing nursing's participation in risk identification and patient safety promotion.
- **Adverse Reactions and Allergies:** Disagreement with the automatic association between severe drug reactions and allergies increased from **26.5%** to **58.6%**, demonstrating progress in understanding the different mechanisms involved in adverse reactions.
- **Clinical Application:** Students demonstrated excellent performance in the post-intervention practical cases: **100%** (**29/29**) correctly identified the toxicity risk associated with ultrarapid metabolism of codeine by `CYP2D6`, while **93.1%** (**27/29**) recognized the need for substantial dose reduction in patients with `TPMT` deficiency.

<p>
  <img src="./plots/enfermagem/2026_1/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_1/pos/04_alergia_ou_metabolismo.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_1/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_1/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

### Nursing 2026/2 (`pre n = 22 | post n = 19; post Q3: n = 18`)

In the 2026/2 Nursing cohort, the educational intervention was also delivered through a Theoretical Lecture and Discussion Group (DG). The results demonstrated progress across different aspects of knowledge, although some misconceptions remained, highlighting opportunities to deepen the content.

- **Medication Safety:** Agreement with the myth that the standard package-insert dose would be sufficient to prevent intoxication decreased from **81.8%** to **52.6%**. Despite the reduction, more than half of participants still agreed with the incorrect statement post-intervention, indicating an important gap.
- **Prevention of Adverse Reactions:** Disagreement with the idea that severe adverse reactions would almost always be unpredictable and inevitable increased from **68.2%** to **94.7%**, representing one of the most pronounced shifts in the cohort.
- **Family History:** Disagreement with the statement that only DNA tests would be useful for identifying pharmacogenetic risks remained virtually stable, shifting from **72.7%** to **72.2%** (**n = 18** valid post-intervention). This result highlights the importance of reinforcing the complementary use of family history in clinical assessment.
- **Clinical Application:** In the codeine case, **78.9%** (**15/19**) of students correctly identified the toxicity risk associated with ultrarapid metabolism by `CYP2D6` (the remaining **21.1%** confused it with rapid elimination without effect). In the `TPMT` deficiency case, the accuracy rate was **100%** (**19/19**), demonstrating excellent recognition of the need for individualized therapy.

<p>
  <img src="./plots/enfermagem/2026_2/pos/01_mito_bula.png" width="45%" />
  <img src="./plots/enfermagem/2026_2/pos/05_azar_ou_genetica.png" width="45%" />
</p>
<p>
  <img src="./plots/enfermagem/2026_2/pos/07_pos_caso_codeina.png" width="45%" />
  <img src="./plots/enfermagem/2026_2/pos/08_pos_caso_tpmt.png" width="45%" />
</p>

</details>

## 🏆 Key Results (Data Insights - Biomedicine 2026/1)
In the Biomedicine cohort, the intervention was conducted exclusively through a **Theoretical Lecture** on pharmacogenetics, without the practical Discussion Group (DG). The data demonstrated that the lecture-only foundation already has a statistically significant impact on correcting conceptual errors (Control Group):

- **The End of the "Wall of Caution":** At baseline, **38.9%** of the Biomedicine cohort chose the "Neutral" option when asked whether intoxications would always be allergies. After the theoretical lecture, indecision dropped to **0%**, with the vast majority (**70.6%**) adopting total disagreement.
  ![Allergy or Metabolism](./plots/biomedicina/pos/04_alergia_ou_metabolismo.png)

- **Pulverization of the Package-Insert Myth:** Reliance on the common-sense notion that the "standard dose saves everyone" was eradicated. The cohort shifted from scattered responses to a solid block of **82.4%** total disagreement post-intervention.
  ![Package-Insert Myth](./plots/biomedicina/pos/01_mito_bula.png)

- **Professional Empowerment:** Total disagreement that genetic risks are the "exclusive responsibility of the medical team" jumped from **72.2%** to **94.1%**, consolidating biomedical students' understanding of the importance of their technical responsibility in diagnostic reports.
  ![Role of the Biomedical Scientist](./plots/biomedicina/pos/02_responsabilidade_biomedicina.png)

## 🛠️ Tech Stack and Tools
This project uses data-oriented statistical programming to extract insights directly from response datasets:
- **Data Collection:** Google Forms (Structured Likert-scale questionnaires).
- **Primary Language:** `R`
- **Data Cleaning and Manipulation (ETL):** `dplyr` / `tidyr` (`tidyverse` package for dataset merging, variable renaming, and factoring).
- **Data Visualization:** `ggplot2` (Generation of comparative charts focused on healthcare storytelling and automated export).

## 📕 Intervention Pipeline Methodology
1. **Literature Review:** Analysis of literature to identify genetic knowledge gaps.
2. **Baseline Collection (Pre):** Structured questionnaire prior to the intervention.
3. **Educational Intervention:** Lecture covering the fundamentals of pharmacogenetics.
4. **Practical Application (DG):** Discussion Group sessions focused on clinical cases (applied in Nursing and Pharmacy; omitted in Biomedicine as a methodological control group).
5. **Validation Collection (Post):** New anonymous questionnaire for pre- and post-intervention comparison and impact measurement.
6. **Statistical Analysis in R:** Scripts to clean (ETL), cross-reference data, and build comparative visualizations of the cohorts.

## 🧱 Repository Structure
- [**`/docs`**](./docs): Literature review, article excerpts, and intervention planning.
- [**`/data`**](./data): Anonymized `.csv` datasets organized by course, cycle, and consolidated version.
- [**`/scripts`**](./scripts): Complete `R` code containing the unified ETL and chart generation pipeline.
- [**`/plots`**](./plots): High-resolution exported charts, organized by course, cycle (`2026_1`, `2026_2`, `2026_geral`), and phase (`pre`, `pos`).

## ▶️ Reproducibility and Execution
This project was designed using relative *pathing* best practices in RStudio. To run the analytical pipeline locally:

1. Clone or download (ZIP) the complete repository structure to ensure the subfolder hierarchy is preserved.
2. Open RStudio via `File > New Project > Existing Directory` at the root of the extracted folder.
3. Open the desired script in the `/scripts` folder (e.g., `02_pos_enfermagem.R` for the Nursing pre/post comparisons, or `01_pre_enfermagem.R` for the baseline).
4. Check the input and output paths in the **Control Panel** (`Painel de Controle`) at the top of the script (to switch between `2026_1`, `2026_2`, and the consolidated `2026` dataset).
5. Run the code (`Ctrl + A` and `Run`). The R pipeline will access the files in `/data` and save the charts directly into the corresponding subfolder in `/plots`.

> **Analytical Scalability:** The code was designed modularly. To analyze a new semester, simply add the new `.csv` dataset to `/data` and update the input variables in the Control Panel, preserving all processing and visualization logic.

---
*Pharmacogenetics Extension Project - Federal University of Minas Gerais (UFMG)*

---

**By Inácio Vieira** *Nursing Student at the Federal University of Minas Gerais (UFMG) | Getting Started in Health Data Analysis* [LinkedIn](https://www.linkedin.com/in/inaciosantosvieira/)
**Faculty Advisor:** Prof. Marcelo Rizzatti Luizon [Lattes](http://lattes.cnpq.br/1264026443614775)
