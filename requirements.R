# Run this script once to install all required packages
# In RStudio: source("requirements.R")

packages <- c(
  "readr",
  "dplyr",
  "ggplot2",
  "corrplot",
  "car",
  "lmtest",
  "sandwich",
  "stargazer"
)

installed <- packages %in% rownames(installed.packages())

if (any(!installed)) {
  cat("Installing missing packages:", packages[!installed], "\n")
  install.packages(packages[!installed])
} else {
  cat("All packages already installed!\n")
}

cat("Loading packages...\n")
invisible(lapply(packages, library, character.only = TRUE))
cat("Ready to run Final_Project.R\n")
