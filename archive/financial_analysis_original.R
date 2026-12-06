# R Script for MDS72 Term Paper - Financial Analysis
# Author: Gokul Kanna Durairaj
# Purpose: Evaluate financial performance metrics for Beiersdorf and HUL

# Load package for table formatting
library(knitr)

# Beiersdorf financial data (in € million, 2024)
beiersdorf_2024 = c(Total_Assets = 13011, Equity = 8495, Current_Assets = 6441, Current_Liabilities = 3097, 
                    Revenue = 9850, PAT = 928, EBIT = 1294, Capex = 437, RND = 354, 
                    Personnel_Costs = 1894, Receivables = 1792)
# HUL financial data (in ₹ crore, 2025)
hul_2025 = c(Total_Assets = 79880, Equity = 49609, Current_Assets = 22051, Current_Liabilities = 16537, 
             Revenue = 63121, PAT = 10671, EBIT = 13065, Capex = 2050, RND = 631, 
             Personnel_Costs = 3077, Receivables = 3819)

# Benchmark data (2024/25 estimates)
benchmarks = data.frame(
  DAX_Avg = c(2.5, 55.0, 10.0, 15.0, 12.0, 5.0, 3.0, 17.0, 5.0, 0.9, 1.8, 55.0),
  NIFTY_Avg = c(6.0, 55.0, 12.0, 20.0, 15.0, 4.0, 1.5, 17.0, 5.0, 0.9, 1.6, 60.0),
  Global_FMCG_Avg = c(2.5, 50.0, 9.0, 20.0, 15.0, 4.5, 2.5, 17.0, 5.0, 0.9, 1.7, 60.0),
  Henkel = c(2.5, 55.0, 7.9, 11.6, 12.5, 4.0, 3.0, 18.0, 5.0, 0.8, 1.8, 70.0),
  ITC = c(4.0, 60.0, 12.0, 28.0, 18.0, 3.0, 1.5, 15.0, 5.0, 0.9, 1.4, 80.0),
  row.names = c("Asset_Growth_Pct", "Equity_Pct", "ROA_Pct", "ROE_Pct", "EBIT_Margin_Pct", 
                "Capex_Pct", "RND_Pct", "Personnel_Pct", "Depreciation_Pct", "Asset_Turnover", 
                "Current_Ratio", "DSO")
)

# Calculate key performance indicators
asset_growth_beiersdorf = (13011 - 12629) / 12629 * 100  # Based on 2023 data
asset_growth_hul = (79880 - 78499) / 78499 * 100
equity_pct_beiersdorf = beiersdorf_2024["Equity"] / beiersdorf_2024["Total_Assets"] * 100
equity_pct_hul = hul_2025["Equity"] / hul_2025["Total_Assets"] * 100
roa_beiersdorf = beiersdorf_2024["PAT"] / beiersdorf_2024["Total_Assets"] * 100
roa_hul = hul_2025["PAT"] / hul_2025["Total_Assets"] * 100
roe_beiersdorf = beiersdorf_2024["PAT"] / beiersdorf_2024["Equity"] * 100
roe_hul = hul_2025["PAT"] / hul_2025["Equity"] * 100
ebit_margin_beiersdorf = beiersdorf_2024["EBIT"] / beiersdorf_2024["Revenue"] * 100
ebit_margin_hul = hul_2025["EBIT"] / hul_2025["Revenue"] * 100
capex_pct_beiersdorf = beiersdorf_2024["Capex"] / beiersdorf_2024["Revenue"] * 100
capex_pct_hul = hul_2025["Capex"] / hul_2025["Revenue"] * 100
rnd_pct_beiersdorf = beiersdorf_2024["RND"] / beiersdorf_2024["Revenue"] * 100
rnd_pct_hul = hul_2025["RND"] / hul_2025["Revenue"] * 100
personnel_pct_beiersdorf = beiersdorf_2024["Personnel_Costs"] / beiersdorf_2024["Revenue"] * 100
personnel_pct_hul = hul_2025["Personnel_Costs"] / hul_2025["Revenue"] * 100
depreciation_pct_beiersdorf = beiersdorf_2024["Total_Assets"] * 0.05 / beiersdorf_2024["Revenue"] * 100
depreciation_pct_hul = hul_2025["Total_Assets"] * 0.05 / hul_2025["Revenue"] * 100
asset_turnover_beiersdorf = beiersdorf_2024["Revenue"] / beiersdorf_2024["Total_Assets"]
asset_turnover_hul = hul_2025["Revenue"] / hul_2025["Total_Assets"]
current_ratio_beiersdorf = beiersdorf_2024["Current_Assets"] / beiersdorf_2024["Current_Liabilities"]
current_ratio_hul = hul_2025["Current_Assets"] / hul_2025["Current_Liabilities"]
dso_beiersdorf = (beiersdorf_2024["Receivables"] / beiersdorf_2024["Revenue"]) * 365
dso_hul = (hul_2025["Receivables"] / hul_2025["Revenue"]) * 365

# Construct Table 3.1 with benchmark comparison
table_3_1 = data.frame(
  KPI = c("Asset Growth (%)", "Equity % Assets", "ROA (%)", "ROE (%)", "EBIT Margin (%)", 
          "Capex % Revenue", "R&D % Revenue", "Personnel % Revenue", "Depreciation % Revenue", 
          "Asset Turnover", "Current Ratio", "DSO (days)"),
  Beiersdorf = c(asset_growth_beiersdorf, equity_pct_beiersdorf, roa_beiersdorf, roe_beiersdorf, 
                 ebit_margin_beiersdorf, capex_pct_beiersdorf, rnd_pct_beiersdorf, 
                 personnel_pct_beiersdorf, depreciation_pct_beiersdorf, asset_turnover_beiersdorf, 
                 current_ratio_beiersdorf, dso_beiersdorf),
  HUL = c(asset_growth_hul, equity_pct_hul, roa_hul, roe_hul, ebit_margin_hul, capex_pct_hul, 
          rnd_pct_hul, personnel_pct_hul, depreciation_pct_hul, asset_turnover_hul, 
          current_ratio_hul, dso_hul),
  DAX_Avg = benchmarks$DAX_Avg,
  NIFTY_Avg = benchmarks$NIFTY_Avg,
  Global_FMCG_Avg = benchmarks$Global_FMCG_Avg,
  Henkel = benchmarks$Henkel,
  ITC = benchmarks$ITC
)
kable(table_3_1, caption = "Table 3.1: Combined KPIs Comparison (2024/25)", digits = 1)

# Section 4: Valuation Analysis

# Input data for valuation models
beiersdorf_val = list(free_cash_flow = 1105, weighted_avg_cost_capital = 0.0603, growth_rate = 0.03, total_shares = 250e6)  # € million
hul_val = list(free_cash_flow = 10600, weighted_avg_cost_capital = 0.111, growth_rate = 0.03, total_shares = 2350e6)  # ₹ crore

# a. Free Cash Flow Time Series (Tables 4.1a and 4.1b)
beiersdorf_ts = data.frame(Year = 2020:2024, FCF = c(1200, 1500, 800, 941, beiersdorf_val$free_cash_flow))
hul_ts = data.frame(Year = 2020:2024, FCF = c(10000, 12000, 14000, 11000, hul_val$free_cash_flow))
kable(beiersdorf_ts, caption = "Table 4.1a: Beiersdorf Free Cash Flow")
kable(hul_ts, caption = "Table 4.1b: HUL Free Cash Flow")

# b. Discounted Cash Flow Valuation (Table 4.2)
projection_period = 0:9
beiersdorf_cash_flows = c(beiersdorf_val$free_cash_flow * 1e6, rep(beiersdorf_val$free_cash_flow * 1e6, 4), (beiersdorf_val$free_cash_flow * 1e6) * (1 + beiersdorf_val$growth_rate)^(1:4), (beiersdorf_val$free_cash_flow * 1e6 * (1 + beiersdorf_val$growth_rate)^4 * (1 + beiersdorf_val$growth_rate) / (beiersdorf_val$weighted_avg_cost_capital - beiersdorf_val$growth_rate)) / (1 + beiersdorf_val$weighted_avg_cost_capital)^4)
beiersdorf_dcf = sum(beiersdorf_cash_flows / (1 + beiersdorf_val$weighted_avg_cost_capital)^projection_period)
beiersdorf_per_share = beiersdorf_dcf / beiersdorf_val$total_shares
hul_cash_flows = c(hul_val$free_cash_flow * 1e7, rep(hul_val$free_cash_flow * 1e7, 4), (hul_val$free_cash_flow * 1e7) * (1 + hul_val$growth_rate)^(1:4), (hul_val$free_cash_flow * 1e7 * (1 + hul_val$growth_rate)^4 * (1 + hul_val$growth_rate) / (hul_val$weighted_avg_cost_capital - hul_val$growth_rate)) / (1 + hul_val$weighted_avg_cost_capital)^4)
hul_dcf = sum(hul_cash_flows / (1 + hul_val$weighted_avg_cost_capital)^projection_period)
hul_per_share = hul_dcf / hul_val$total_shares
table_4_2 = data.frame(
  Company = c("Beiersdorf", "HUL"),
  WACC_Percent = 100 * c(beiersdorf_val$weighted_avg_cost_capital, hul_val$weighted_avg_cost_capital),
  Growth_Rate_Percent = 100 * c(beiersdorf_val$growth_rate, hul_val$growth_rate),
  DCF_Per_Share = c(beiersdorf_per_share, hul_per_share)
)
kable(table_4_2, caption = "Table 4.2: Discounted Cash Flow Valuation", digits = 2)

# c. Bond Valuation (Table 4.3)
beiersdorf_bond_value = sum(rep(1.625, 7) / (1 + 0.03)^(1:7)) + 100 / (1 + 0.03)^7
hul_bond_value = sum(6 / (1 + 0.07)^(1:1)) + 100 / (1 + 0.07)^1
table_4_3 = data.frame(Company = c("Beiersdorf", "HUL"), Yield_Percent = c(3, 7), NPV = c(beiersdorf_bond_value, hul_bond_value))
kable(table_4_3, caption = "Table 4.3: Bond Valuation", digits = 2)

# d. Dividend Discount Model Valuation (Table 4.4)
beiersdorf_dividend_next = tail(c(0.7, 0.7, 0.7, 1.0, 1.0), 1) * (1 + beiersdorf_val$growth_rate)
beiersdorf_required_return = 0.02 + 0.29 * (0.07 - 0.02)
beiersdorf_ddm = beiersdorf_dividend_next / (beiersdorf_required_return - beiersdorf_val$growth_rate)
hul_dividend_next = tail(c(40, 34, 34, 39, 42), 1) * (1 + hul_val$growth_rate)
hul_required_return = 0.06 + 0.76 * (0.12 - 0.06)
hul_ddm = hul_dividend_next / (hul_required_return - hul_val$growth_rate)
table_4_4 = data.frame(
  Company = c("Beiersdorf", "HUL"),
  Beta = c(0.29, 0.76),
  Required_Return_Percent = 100 * c(beiersdorf_required_return, hul_required_return),
  Growth_Rate_Percent = 100 * c(beiersdorf_val$growth_rate, hul_val$growth_rate),
  DDM_Value = c(beiersdorf_ddm, hul_ddm)
)
kable(table_4_4, caption = "Table 4.4: Dividend Discount Model Valuation", digits = 2)

# e. Risk-Return Analysis (Table 4.5)
table_4_5 = data.frame(
  Company = c("Beiersdorf", "HUL"),
  Beta = c(0.29, 0.76),
  Risk_Free_Rate_Percent = 100 * c(0.02, 0.06),
  Market_Return_Percent = 100 * c(0.07, 0.12),
  Required_Return_Percent = 100 * c(beiersdorf_required_return, hul_required_return)
)
kable(table_4_5, caption = "Table 4.5: Risk-Return Analysis", digits = 2)

# f. Risk Management Note
## Beiersdorf hedges 80% of currency risk as per 2024 Annual Report

# Chart
par(mar = c(5, 4, 4, 4) + 0.1)
plot(2020:2024, c(1200, 1500, 800, 941, 1105), type = "l", col = "#1f77b4", 
      xlab = "Year", ylab = "FCF Beiersdorf (€m)", main = "Figure 4.1: FCF Trend")
par(new = TRUE)
plot(2020:2024, c(10000, 12000, 14000, 11000, 10600), type = "l", col = "#2ca02c", 
      axes = FALSE, xlab = "", ylab = "")
axis(4, at = pretty(c(10000, 14000)), col.axis = "#2ca02c")
mtext("FCF HUL (₹ Cr)", side = 4, line = 3, col = "#2ca02c")
legend("topright", legend = c("Beiersdorf", "HUL"), col = c("#1f77b4", "#2ca02c"), lty = 1)
