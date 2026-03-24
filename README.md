# 🧠 Student Mental Health: Impact of Psychological Factors on Stress

![R](https://img.shields.io/badge/R-4.0+-276DC3?style=for-the-badge&logo=r&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Dataset](https://img.shields.io/badge/Dataset-1%2C100%2B%20Students-orange?style=for-the-badge)

> A regression analysis studying how study load, anxiety, depression, and self-esteem predict stress levels in students — using hypothesis testing, robust standard errors, and diagnostic checks.

---

## 📊 Key Findings

| Predictor | Effect on Stress | p-value | Significant? |
|---|---|---|---|
| Study Load | +0.094 per unit ↑ | < 0.001 | ✅ Yes |
| Anxiety Level | +0.036 per unit ↑ | < 0.001 | ✅ Yes |
| Depression | +0.024 per unit ↑ | < 0.001 | ✅ Yes |
| Self-Esteem | −0.030 per unit ↑ | < 0.001 | ✅ Yes |

**Model R² = 0.7095** — psychological factors explain ~71% of the variance in student stress levels.

- 96% of students in the dataset reported depression symptoms
- 96% reported bullying experience
- Peak anxiety occurs in students with high study loads and low self-esteem

---

## 📁 Project Structure

```
student-stress-analysis/
│
├── Final_Project.R           # Main analysis script (run this)
├── StressLevelDataset.csv    # Dataset (1,100 student records)
├── requirements.R            # All R packages needed
├── .gitignore                # Ignores R environment files
└── README.md                 # You are here
```

---

## 🔍 What This Project Does

1. **Loads** a dataset of 1,100+ student records with 20+ psychological, physiological, and social variables
2. **Explores** the data — correlation heatmaps, summary statistics, missing value checks
3. **Tests** four individual hypotheses via simple linear regression (study load, anxiety, depression, self-esteem vs stress)
4. **Checks assumptions** — residual plots, Breusch-Pagan test for heteroscedasticity
5. **Corrects** for heteroscedasticity using robust standard errors (HC correction via `sandwich` package)
6. **Runs** a full multivariate regression with all four psychological predictors
7. **Visualises** anxiety distributions, bullying prevalence, depression rates, and stress factor correlations

---

## 📐 Hypotheses Tested

**Main Hypothesis:** There is a linear relationship between psychological factors (study load, self-esteem, depression, anxiety) and student stress levels.

All four predictors were found to be statistically significant (p < 0.001), supporting the hypothesis.

**Sub-findings:**
- Study load is the strongest positive predictor of stress
- Self-esteem is the only negative predictor (higher self-esteem → lower stress)
- Bullying correlates significantly with mental health history (r = computed in script)
- Future career concerns also show meaningful correlation with stress

---

## 🚀 Setup & Running

### 1. Clone the repo
```bash
git clone https://github.com/YOUR_USERNAME/student-stress-analysis.git
cd student-stress-analysis
```

### 2. Open R or RStudio
Download RStudio free at: https://posit.co/download/rstudio-desktop/

### 3. Install required packages
Run this once in your R console:
```r
source("requirements.R")
```

### 4. Run the analysis
Open `Final_Project.R` in RStudio and click **"Source"**, or run:
```r
source("Final_Project.R")
```

All plots will appear in the RStudio Plots panel and can be exported from there.

---

## 📦 Dependencies

| Package | Purpose |
|---|---|
| `readr` | Fast CSV loading |
| `dplyr` | Data manipulation |
| `ggplot2` | Visualisations |
| `corrplot` | Correlation heatmaps |
| `car` | Regression diagnostics |
| `lmtest` | Breusch-Pagan heteroscedasticity test |
| `sandwich` | Robust standard errors (HC correction) |
| `stargazer` | Publication-quality regression tables |

---

## 📚 Dataset

**Student Stress Factors Dataset**  
1,100 student records with 20 variables covering:
- Psychological: anxiety level, depression, self-esteem, mental health history
- Academic: study load, future career concerns, academic performance
- Social: bullying, social support, extracurricular activities
- Physiological: sleep quality, headache, blood pressure, breathing problems

Source: [Kaggle — Student Stress Factors](https://www.kaggle.com/datasets/rxnach/student-stress-factors-a-comprehensive-analysis)

---

## 🔮 Potential Improvements

- [ ] Add logistic regression to classify high vs low stress
- [ ] Try ridge/lasso regression to handle multicollinearity
- [ ] Build an RShiny dashboard for interactive exploration
- [ ] Expand dataset across different universities/countries

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

## 🙏 Acknowledgements

- Course: MSIS 642 — Multivariate and Regression Analysis
- Dataset contributors on Kaggle
