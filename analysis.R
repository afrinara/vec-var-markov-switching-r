# Econometric Analysis: Assignment 2
# Part 1: Quantity Theory of Money (VEC vs. VAR)
# Part 2: US GDP Growth Rate (Markov-Switching Model)

# Install packages if not already installed:
# install.packages(c("tseries", "vars", "dynlm", "MSwM", "fBasics", "TTR"))

library(tseries)
library(vars)
library(dynlm)
library(MSwM)
library(fBasics)
library(TTR)

# ==========================================
# PART 1: VEC vs. VAR (Quantity Theory of Money)
# ==========================================

Problem1 <- read.delim("Problem1.txt")
qtm <- ts(Problem1, start = c(1961, 1), end = c(2005, 4), frequency = 4)

# 1. Static OLS regression
reg1.dyn <- dynlm(p ~ m, data = qtm)
summary(reg1.dyn)

# 2. ADF Stationarity Tests (Levels and First Differences)
adf.test(qtm[, "m"])
adf.test(qtm[, "p"])
adf.test(diff(qtm[, "m"]))
adf.test(diff(qtm[, "p"]))

# 3. Cointegration test on residuals
ehat <- resid(reg1.dyn)
reg2.dyn <- dynlm(d(ehat) ~ L(ehat))
summary(reg2.dyn)

# 4. Vector Error Correction (VEC) estimation
vecm <- dynlm(d(m) ~ L(ehat), data = qtm)
summary(vecm)

vecp <- dynlm(d(p) ~ L(ehat), data = qtm)
summary(vecp)

# 5. VAR model & Orthogonal Impulse Response Functions (IRF)
Dm <- diff(qtm[, "m"])
Dp <- diff(qtm[, "p"])
varmat <- as.matrix(cbind(Dm, Dp))
varfit <- VAR(varmat)
impresp <- irf(varfit)
plot(impresp)

# ==========================================
# PART 2: Markov-Switching Model (US GDP Growth)
# ==========================================

Problem2 <- read.csv("Problem2.txt", sep = "")
roc1 <- ROC(Problem2[, "gdp"])

# Plot US GDP growth rate
plot(roc1, type = "l", main = "US Quarterly GDP Growth Rate (1947-2010)", ylab = "Growth Rate")

# Fit linear baseline model
mod1 <- lm(roc1 ~ 1)

# Markov-switching model with p = 1
msm_ar1 <- msmFit(mod1, k = 2, sw = c(TRUE, TRUE, TRUE), p = 1)
summary(msm_ar1)

# Markov-switching model with p = 2
msm_ar2 <- msmFit(mod1, k = 2, sw = c(TRUE, TRUE, TRUE, TRUE), p = 2)
summary(msm_ar2)
