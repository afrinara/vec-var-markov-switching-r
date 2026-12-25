# vec-var-markov-switching-r
Econometric time series analysis in R: cointegration, VEC vs. VAR modeling of money supply &amp; price levels (1961–2005), and Markov-switching modeling of US GDP growth (1947–2010).
# Econometric Analysis: VEC/VAR & Markov-Switching Models

This repository contains my econometric analysis examining two macroeconomic questions using R:
1. **Part 1 (Quantity Theory of Money):** Cointegration testing, Vector Error Correction (VEC), and Vector Autoregression (VAR) modeling of quarterly money supply (`m`) and price level (`p`) from **1961–2005**.
2. **Part 2 (US GDP Growth Regimes):** Two-regime Markov-switching autoregressive modeling of quarterly US GDP growth rates from **1947–2010**.

## Key Findings

### Part 1: Quantity Theory of Money (`Problem1.txt`)
- **OLS Regression:** $p = 0.019366 + 0.232784m + e$. Since the coefficient on money supply is `0.2328` (well below `1`), the Quantity Theory of Money does not hold in this sample.
- **Stationarity (ADF Tests):** Both `m` (`p = 0.3102`) and `p` (`p = 0.3698`) are non-stationary at levels, and become stationary after first differencing (`p = 0.01` for both).
- **Cointegration & Model Selection:** The residual unit root test yields `t = -1.648`, which is greater than the 5% critical $\tau$-value of `-3.37`. Because there is no cointegration, a **VEC model** is inappropriate and its error-correction terms are statistically insignificant. A **VAR model** is used instead to capture short-run interdependencies.
- **Impulse Response Analysis (IRFs):** Shocks to `Dm` die down on themselves after ~4 quarters and show no meaningful impact on `Dp`. Shocks to `Dp` affect `Dm` for ~7 quarters before dying out, and persist on `Dp` itself for ~5 quarters.

### Part 2: US GDP Growth Rate (`Problem2.txt`)
- **Model Comparison:** Two-regime Markov-switching models were fitted at lag orders `p = 1` and `p = 2`.
- **Selected Model (`p = 1`):** Chosen by lower AIC (`-1703.646` vs. `-1703.003` for `p = 2`).
- **Transition Probabilities & Expected Durations:**
  - Regime 1 → Regime 2: `0.0264` (expected duration ≈ **38 quarters / ~9.5 years**).
  - Regime 2 → Regime 1: `0.0593` (expected duration ≈ **17 quarters / ~4 years**).

## Files
- `Assignment_2_Report.pdf` – Full written report with equations, test interpretations, and figures.
- `analysis.R` – Clean, reproducible R script for both analyses.
- `Problem1.txt` – Quarterly money supply (`m`) and price level (`p`) dataset (1961–2005).
- `Problem2.txt` – Quarterly US GDP dataset (1947–2010).

## Tools & R Packages
- **R** (`tseries`, `vars`, `dynlm`, `MSwM`, `fBasics`, `TTR`)
