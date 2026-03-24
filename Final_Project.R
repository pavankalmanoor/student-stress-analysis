# Load necessary libraries
library(readr)
library(dplyr)
library(ggplot2)
library(corrplot)
library(car)
library(lmtest)
library(sandwich)
library(stargazer)
# Loading dataset
df <- read_csv("StressLevelDataset.csv")

#Main Hypothesis:There is a linear relationship between the independent variables (study_load, self_esteem, depression, and anxiety_level)(Psychological factors) and the dependent variable (stress_level).

# Display first few rows
head(df)

# Overview of the dataset
str(df)

# Statistical summary
summary(df)

# Check for duplicates
sum(duplicated(df))

# Check for missing values
sum(is.na(df))

# Calculate correlation
correlation_df <- cor(df)

# Filtering physiological factors
physiological_factors <- df %>% select(headache, blood_pressure, sleep_quality, breathing_problem, stress_level)

# Correlation for physiological factors
correlation_physiological <- cor(physiological_factors)

# Heatmap for physiological factors
corrplot(correlation_physiological, method = "color", type = "full", tl.cex = 0.7)

# Linear Regression for Study Load and Stress Level
lm_study_load <- lm(stress_level ~ study_load, data = df)
summary(lm_study_load)

# Linear Regression for Self-esteem and Stress Level
lm_self_esteem <- lm(stress_level ~ self_esteem, data = df)
summary(lm_self_esteem)

# Linear Regression for Depression and Stress Level
lm_depression <- lm(stress_level ~ depression, data = df)
summary(lm_depression)

# Linear Regression for Anxiety Level and Stress Level
lm_anxiety <- lm(stress_level ~ anxiety_level, data = df)
summary(lm_anxiety)

# Check assumptions and diagnostics for each model
# Residual plots for linearity and homoscedasticity
plot(lm_study_load)
plot(lm_self_esteem)
plot(lm_depression)
plot(lm_anxiety)

# Check For Heteroscadasticity 

bptest(lm_study_load)
bptest(lm_depression)
bptest(lm_self_esteem)
bptest(lm_anxiety)


# Function to calculate robust standard errors

calculate_robust_se <- function(model) {
  robust_se <- sqrt(diag(vcovHC(model)))
  return(robust_se)
}

# Function to compute 95% confidence intervals
calculate_95_ci <- function(model, robust_se) {
  coef_values <- coef(model)
  lower_ci <- coef_values - 1.96 * robust_se
  upper_ci <- coef_values + 1.96 * robust_se
  
  ci_matrix <- cbind(lower_ci, upper_ci)
  return(ci_matrix)
}

# Calculate robust standard errors for each model
se_study_load <- calculate_robust_se(lm_study_load)
se_depression <- calculate_robust_se(lm_depression)
se_self_esteem <- calculate_robust_se(lm_self_esteem)
se_anxiety <- calculate_robust_se(lm_anxiety)

# Compute 95% confidence intervals for each model
ci_study_load <- calculate_95_ci(lm_study_load, se_study_load)
ci_depression <- calculate_95_ci(lm_depression, se_depression)
ci_self_esteem <- calculate_95_ci(lm_self_esteem, se_self_esteem)
ci_anxiety <- calculate_95_ci(lm_anxiety, se_anxiety)

# Display the results
print("95% Confidence Intervals for lm_study_load:")
print(ci_study_load)

print("95% Confidence Intervals for lm_depression:")
print(ci_depression)

print("95% Confidence Intervals for lm_self_esteem:")
print(ci_self_esteem)

print("95% Confidence Intervals for lm_anxiety:")
print(ci_anxiety)


# Running a Linear regression on all the phychological factors
lm_model <- lm(stress_level ~ study_load + depression + self_esteem + anxiety_level, data = df)

# Compute robust standard errors
robust_se <- sqrt(diag(vcovHC(lm_model)))

summary(lm_model)

# Display coefficients with robust standard errors using stargazer
stargazer(lm_model, type = "text", se = list(robust_se), title = "Linear Regression Results", header = FALSE)


# Number of students with health issue
students_health_issue <- df %>% filter(mental_health_history == 1)
cat('Number of students that have reported a health issue is:', nrow(students_health_issue), '\n')

# Percentage with health issue
percentage_health_issue <- (nrow(students_health_issue) / nrow(df)) * 100
cat('The percentage of students that have reported a health issue is:', round(percentage_health_issue, 2), '%\n')

# Average anxiety level
average_anxiety <- mean(df$anxiety_level, na.rm = TRUE)
cat('Average anxiety of students in this dataset is:', round(average_anxiety, 2), '\n')

# Histogram for anxiety levels
ggplot(df, aes(x = anxiety_level)) + geom_histogram(binwidth = 1, fill = "lightcoral", color = "black") +
  ggtitle("Anxiety Levels in students") + xlab("Anxiety Level") + ylab("Number of Students")

# Correlation between study load and stress level
correlation <- cor(df$study_load, df$stress_level)
cat('The correlation between study load and stress level is:', round(correlation, 2), '\n')

# Average self-esteem level
average_selfsteem <- mean(df$self_esteem, na.rm = TRUE)
cat('The average of self-esteem in the dataset is:', round(average_selfsteem, 2), '\n')

# Count of students below average self-esteem
students_below_average <- sum(df$self_esteem < average_selfsteem)
cat('Number of students that have less than the average level of self-esteem is:', students_below_average, '\n')

# Bar plot for self-esteem levels
ggplot(data.frame(Category = c("Students Below Average", "Students Greater Average"), Count = c(students_below_average, nrow(df) - students_below_average)), 
       aes(x = Category, y = Count, fill = Category)) + geom_bar(stat = "identity") +
  ggtitle("Self-Esteem Levels in Students") + ylab("Number of Students")

# Count of students with depression
students_with_depression <- sum(df$depression > 0)
cat('Number of students with depression is:', students_with_depression, '\n')

# Percentage of students with depression
percentage_depression <- (students_with_depression / nrow(df)) * 100
cat('Percentage of students with depression is:', round(percentage_depression, 2), '%\n')

# Pie chart for depression
pie(c(students_with_depression, nrow(df) - students_with_depression), 
    labels = c("Students with Depression", "Students with no Depression"), 
    col = c("lightcoral", "gray"), 
    main = "Percentage of Students with Depression")

# Count of students bullied
students_bullying <- sum(df$bullying > 0)
cat('Number of Students with bullying experience is:', students_bullying, '\n')

# Percentage of students bullied
percentage_bullying <- (students_bullying / nrow(df)) * 100
cat('Percentage of students that have experienced bullying is:', round(percentage_bullying, 2), '%\n')

# Pie chart for bullying
pie(c(students_bullying, nrow(df) - students_bullying), 
    labels = c("Students bullied", "Students not bullied"), 
    col = c("lightcoral", "gray"), 
    main = "Students with Bullying Experience")

# Count of students in extracurricular activity
extra_activity_counting <- sum(df$extracurricular_activities > 0)
cat('Number of students that participate in any extracurricular activity:', extra_activity_counting, '\n')

# Percentage of students in extracurricular activity
percentage_activity <- (extra_activity_counting / nrow(df)) * 100
cat('Percentage of students that participate in any extracurricular activity:', round(percentage_activity, 2), '%\n')

# Correlation between future career concerns, bullying, and stress
stress_factors <- df %>% select(future_career_concerns, bullying, stress_level)
correlation_factors <- cor(stress_factors)
corrplot(correlation_factors, method = "color", type = "full", tl.cex = 0.7)

# Correlation between bullying and mental health history
correlation_bullying_hh <- cor(df$bullying, df$mental_health_history)
cat('Correlation between bullying and mental health history:', round(correlation_bullying_hh, 2), '\n')



