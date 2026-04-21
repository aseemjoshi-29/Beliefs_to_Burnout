# From Beliefs to Burnout: A Chain Mediation of Growth Mindset, Grit and Flow Proneness

This contains the data and R code for the research project investigating the psychological pathways from personal beliefs to academic burnout. 
The study explores how a **Growth Mindset** predicts lower levels of **Burnout** through the serial mediation of **Grit** and **Flow Proneness**.

## Authors
- **Aseem Joshi** 
- **Dr. Sangeeta Kamath**

---

## Research Overview

### Objectives
1. To determine if the predictive relationship between Growth Mindset and Burnout is mediated by Grit and Flow Proneness at Work (Studies).
2. To examine whether Grit and Flow Proneness function as valid serial mediators in this relationship.

### Hypotheses
- **H1**: Grit significantly mediates the relationship between Growth Mindset and Burnout.
- **H2**: Flow Proneness significantly mediates the relationship between Growth Mindset and Burnout.
- **H3**: Grit and Flow Proneness in Work (Studies) serially mediate the relationship between Growth Mindset and Burnout.

---

## Methodology

### Sample
- **Size**: N = 109 (Female = 83, Male = 26)
- **Sampling Technique**: Snowball Sampling

### Measures
- **Growth Mindset**: 8-Item Growth Mindset Scale (Sigmundsson & Haga, 2024)
- **Grit**: Triarchic Measure of Grit Scale (Datu et al., 2017)
- **Flow Proneness**: Swedish Flow Proneness Questionnaire - Work/Studies Domain (Ullén et al., 2011)
- **Burnout**: Maslach Burnout Inventory - Student Survey (Bresó et al., 2007)

### Data Analysis
The analysis was conducted using **RStudio** (R Core Team, 2025).
- **Descriptive Statistics**: Calculated using the `stats` and `flextable` packages.
- **Inferential Statistics**: SEM-based bootstrapped Path Analysis (10,000 bootstraps) performed using the `lavaan` package.

---

## Key Findings

The model showed just identified indices (**CFI = 1, TLI = 1, RMSEA = 0, SRMR = 0**).

- **Direct Effects**: Growth Mindset significantly predicts Grit ($\beta = 0.49$) and Flow Proneness ($\beta = 0.29$).
- **Serial Mediation**: The path from **Mindset → Grit → Flow → Burnout** was significant ($\beta = -0.24, SE = 0.07, p < 0.01$).
- **Conclusion**: In the Indian student population, Growth Mindset negatively predicts Burnout through the serial mediation of Grit and Flow Proneness.

---

## Repository Structure

The repository is organized as follows:

- `scripts/`: R scripts for data cleaning, descriptive analysis, and the `lavaan` path model.
- `outputs/`: Standardized mediation coefficients and path diagrams.

## Requirements

To replicate the analysis, ensure you have R installed along with the following packages:
```r
install.packages(c("lavaan", "dplyr", "flextable", "stats"))
