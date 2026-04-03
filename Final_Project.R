# Load required libraries -------------------------------------------------
library(readr)
library(dplyr)
library(ggplot2)
library(corrplot)
library(car)
library(lmtest)
library(sandwich)
library(stargazer)

# Load dataset ------------------------------------------------------------
df <- read_csv("StressLevelDataset.csv")

# Hypothesis --------------------------------------------------------------
# There is a linear relationship between the psychological predictors
# study_load, self_esteem, depression, and anxiety_level and the outcome
# variable stress_level.

# Initial review ----------------------------------------------------------
head(df)
str(df)
summary(df)
sum(duplicated(df))
sum(is.na(df))

# Correlation review ------------------------------------------------------
correlation_df <- cor(df)
physiological_factors <- df %>%
  select(headache, blood_pressure, sleep_quality, breathing_problem, stress_level)
correlation_physiological <- cor(physiological_factors)
corrplot(correlation_physiological, method = "color", type = "full", tl.cex = 0.7)

# Simple regressions ------------------------------------------------------
lm_study_load <- lm(stress_level ~ study_load, data = df)
lm_self_esteem <- lm(stress_level ~ self_esteem, data = df)
lm_depression <- lm(stress_level ~ depression, data = df)
lm_anxiety <- lm(stress_level ~ anxiety_level, data = df)

summary(lm_study_load)
summary(lm_self_esteem)
summary(lm_depression)
summary(lm_anxiety)

# Diagnostics -------------------------------------------------------------
plot(lm_study_load)
plot(lm_self_esteem)
plot(lm_depression)
plot(lm_anxiety)

bptest(lm_study_load)
bptest(lm_depression)
bptest(lm_self_esteem)
bptest(lm_anxiety)

# Helper functions --------------------------------------------------------
calculate_robust_se <- function(model) {
  sqrt(diag(vcovHC(model)))
}

calculate_95_ci <- function(model, robust_se) {
  coef_values <- coef(model)
  lower_ci <- coef_values - 1.96 * robust_se
  upper_ci <- coef_values + 1.96 * robust_se
  cbind(lower_ci, upper_ci)
}

# Robust standard errors and confidence intervals ------------------------
se_study_load <- calculate_robust_se(lm_study_load)
se_depression <- calculate_robust_se(lm_depression)
se_self_esteem <- calculate_robust_se(lm_self_esteem)
se_anxiety <- calculate_robust_se(lm_anxiety)

ci_study_load <- calculate_95_ci(lm_study_load, se_study_load)
ci_depression <- calculate_95_ci(lm_depression, se_depression)
ci_self_esteem <- calculate_95_ci(lm_self_esteem, se_self_esteem)
ci_anxiety <- calculate_95_ci(lm_anxiety, se_anxiety)

print("95% confidence intervals for study load model:")
print(ci_study_load)

print("95% confidence intervals for depression model:")
print(ci_depression)

print("95% confidence intervals for self-esteem model:")
print(ci_self_esteem)

print("95% confidence intervals for anxiety model:")
print(ci_anxiety)

# Multivariate model ------------------------------------------------------
lm_model <- lm(stress_level ~ study_load + depression + self_esteem + anxiety_level, data = df)
robust_se <- sqrt(diag(vcovHC(lm_model)))
summary(lm_model)
stargazer(lm_model, type = "text", se = list(robust_se), title = "Linear Regression Results", header = FALSE)

# Descriptive findings ----------------------------------------------------
students_health_issue <- df %>% filter(mental_health_history == 1)
cat("Number of students reporting a mental health history:", nrow(students_health_issue), "\n")

percentage_health_issue <- (nrow(students_health_issue) / nrow(df)) * 100
cat("Percentage of students reporting a mental health history:", round(percentage_health_issue, 2), "%\n")

average_anxiety <- mean(df$anxiety_level, na.rm = TRUE)
cat("Average anxiety level:", round(average_anxiety, 2), "\n")

ggplot(df, aes(x = anxiety_level)) +
  geom_histogram(binwidth = 1, fill = "lightcoral", color = "black") +
  ggtitle("Anxiety Levels in Students") +
  xlab("Anxiety Level") +
  ylab("Number of Students")

correlation <- cor(df$study_load, df$stress_level)
cat("Correlation between study load and stress level:", round(correlation, 2), "\n")

average_selfesteem <- mean(df$self_esteem, na.rm = TRUE)
cat("Average self-esteem level:", round(average_selfesteem, 2), "\n")

students_below_average <- sum(df$self_esteem < average_selfesteem)
cat("Number of students below the average self-esteem level:", students_below_average, "\n")

ggplot(
  data.frame(
    Category = c("Below Average", "Above Average"),
    Count = c(students_below_average, nrow(df) - students_below_average)
  ),
  aes(x = Category, y = Count, fill = Category)
) +
  geom_bar(stat = "identity") +
  ggtitle("Self-Esteem Levels in Students") +
  ylab("Number of Students")

students_with_depression <- sum(df$depression > 0)
cat("Number of students with depression symptoms:", students_with_depression, "\n")

percentage_depression <- (students_with_depression / nrow(df)) * 100
cat("Percentage of students with depression symptoms:", round(percentage_depression, 2), "%\n")

pie(
  c(students_with_depression, nrow(df) - students_with_depression),
  labels = c("Students with Depression", "Students without Depression"),
  col = c("lightcoral", "gray"),
  main = "Students with Depression Symptoms"
)

students_bullying <- sum(df$bullying > 0)
cat("Number of students reporting bullying experience:", students_bullying, "\n")

percentage_bullying <- (students_bullying / nrow(df)) * 100
cat("Percentage of students reporting bullying experience:", round(percentage_bullying, 2), "%\n")

pie(
  c(students_bullying, nrow(df) - students_bullying),
  labels = c("Students Bullied", "Students Not Bullied"),
  col = c("lightcoral", "gray"),
  main = "Bullying Experience"
)

extra_activity_count <- sum(df$extracurricular_activities > 0)
cat("Number of students participating in extracurricular activities:", extra_activity_count, "\n")

percentage_activity <- (extra_activity_count / nrow(df)) * 100
cat("Percentage of students participating in extracurricular activities:", round(percentage_activity, 2), "%\n")

stress_factors <- df %>% select(future_career_concerns, bullying, stress_level)
correlation_factors <- cor(stress_factors)
corrplot(correlation_factors, method = "color", type = "full", tl.cex = 0.7)

correlation_bullying_history <- cor(df$bullying, df$mental_health_history)
cat("Correlation between bullying and mental health history:", round(correlation_bullying_history, 2), "\n")
