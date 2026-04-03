# Student Stress Analysis

Regression-based analysis of student stress using psychological, academic, and social variables. The project evaluates how study load, anxiety, depression, and self-esteem relate to stress levels through hypothesis testing, regression diagnostics, and robust standard errors.

## Overview

This repository studies how psychological factors influence student stress in a dataset of more than 1,100 students. It is framed as an academic analysis project with clear statistical interpretation rather than as a predictive application.

## Key Findings

| Predictor | Effect on Stress | p-value | Significant |
| --- | --- | --- | --- |
| Study Load | +0.094 per unit | < 0.001 | Yes |
| Anxiety Level | +0.036 per unit | < 0.001 | Yes |
| Depression | +0.024 per unit | < 0.001 | Yes |
| Self-Esteem | -0.030 per unit | < 0.001 | Yes |

The model explains approximately 71% of the variance in stress level, which indicates that the selected factors capture a large portion of the observed signal in the dataset.

## Repository Structure

```text
student-stress-analysis/
|-- Final_Project.R
|-- StressLevelDataset.csv
|-- requirements.R
`-- README.md
```

## Analysis Workflow

1. Load and inspect the dataset.
2. Review descriptive statistics, duplicates, and missing values.
3. Compute correlations for selected factor groups.
4. Fit individual regressions for core psychological predictors.
5. Review diagnostics and heteroscedasticity tests.
6. Estimate robust standard errors and confidence intervals.
7. Fit a multivariate regression using the main psychological predictors.
8. Summarize related findings on bullying, mental health history, and extracurricular participation.

## Installation and Usage

### Clone the repository

```bash
git clone https://github.com/pavankalmanoor/student-stress-analysis.git
cd student-stress-analysis
```

### Install required R packages

```r
source("requirements.R")
```

### Run the analysis

```r
source("Final_Project.R")
```

## Dependencies

- `readr`
- `dplyr`
- `ggplot2`
- `corrplot`
- `car`
- `lmtest`
- `sandwich`
- `stargazer`

## Dataset

Source: [Student Stress Factors Dataset on Kaggle](https://www.kaggle.com/datasets/rxnach/student-stress-factors-a-comprehensive-analysis)

The dataset includes psychological, academic, physiological, and social variables such as anxiety level, depression, self-esteem, study load, bullying, social support, and stress level.

## Notes

This project should be interpreted as an educational and analytical exercise. Findings are useful for understanding the dataset and demonstrating regression workflow, but they do not substitute for clinical or institutional mental health assessment.
