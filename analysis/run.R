# Run from repository root: Rscript analysis/run.R
source("analysis/models.R")
read_input <- function(file) read.csv(file.path("data", file), na.strings = "")
filings <- read_input("filing_extract.csv")
assumptions <- read_input("valuation_assumptions.csv")
segments <- read_input("segments.csv")
peers <- read_input("peer_context.csv")
peers$nominal_revenue_growth_pct <- 100 * (peers$revenue_current / peers$revenue_prior - 1)
peers$margin_on_stated_basis_pct <- 100 * peers$operating_profit / peers$revenue_current
stopifnot(!anyDuplicated(filings[c("company", "period_end")]),
          !anyDuplicated(assumptions$company),
          setequal(filings$company, assumptions$company),
          all(filings$assets > 0 & filings$equity > 0 &
              filings$revenue > 0 & filings$current_liabilities > 0))
ratios <- filing_ratios(filings)
totals <- aggregate(cbind(revenue_prior, revenue_current) ~ company, segments, sum)
latest <- filings[!duplicated(filings$company, fromLast = TRUE), ]
prior <- filings[!duplicated(filings$company), ]
stopifnot(identical(totals$company, latest$company),
          all(totals$revenue_current == latest$revenue),
          all(totals$revenue_prior == prior$revenue))
segments$revenue_mix_pct <- 100 * segments$revenue_current /
  ave(segments$revenue_current, segments$company, FUN = sum)
segments$nominal_revenue_growth_pct <- 100 *
  (segments$revenue_current / segments$revenue_prior - 1)
valuation <- do.call(rbind, lapply(seq_len(nrow(assumptions)), function(i) {
  a <- assumptions[i, ]
  v <- timing_dcf(a$base_cash_flow, a$wacc, a$terminal_growth)
  r <- with(a, risk_free + beta * (market_return - risk_free))
  data.frame(company = a$company,
             archival_dcf_per_share = original_dcf(a$base_cash_flow, a$wacc, a$terminal_growth) *
               a$unit_to_million / a$shares_million,
             timing_aligned_pv_in_filing_units = v$total,
             terminal_share_pct = 100 * v$terminal / v$total,
             timing_aligned_pv_divided_by_study_shares = v$total * a$unit_to_million / a$shares_million,
             ddm_per_share = dividend_value(a$dividend_base, r, a$terminal_growth),
             required_return_pct = 100 * r,
             bond_pv_per_100 = bond_price(a$bond_coupon, a$bond_yield, a$bond_years))
}))
grid <- do.call(rbind, lapply(seq_len(nrow(assumptions)), function(i) {
  a <- assumptions[i, ]
  p <- expand.grid(wacc = a$wacc + c(-.02, -.01, 0, .01, .02),
                   terminal_growth = seq(.01, .04, .005))
  p <- p[p$wacc > p$terminal_growth, ]
  p$company <- a$company
  p$pv_in_filing_units <- mapply(function(w, g) {
    timing_dcf(a$base_cash_flow, w, a$terminal_growth, terminal_g = g)$total
  }, p$wacc, p$terminal_growth)
  p
}))
out <- if (length(commandArgs(trailingOnly = TRUE))) commandArgs(trailingOnly = TRUE)[1] else "results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
write_output <- function(x, file) write.csv(x, file.path(out, file), row.names = FALSE, na = "")
write_output(ratios, "filing_ratios.csv")
write_output(segments, "segment_mix.csv")
write_output(peers, "peer_context.csv")
write_output(valuation, "valuation_reconciliation.csv")
write_output(grid, "dcf_sensitivity.csv")

svg(file.path(out, "terminal_sensitivity.svg"), width = 8.5, height = 4.2, bg = "white")
par(mfrow = c(1, 2), mar = c(4, 4.7, 2.4, 1.1), las = 1)
cols <- c("#34586c", "#b87936", "#567360")
for (i in seq_len(nrow(assumptions))) {
  a <- assumptions[i, ]
  waccs <- a$wacc + c(-.01, 0, .01)
  gs <- seq(.01, .04, .005)
  vals <- sapply(waccs, function(w) sapply(gs, function(g)
    timing_dcf(a$base_cash_flow, w, a$terminal_growth, terminal_g = g)$total / 1000))
  matplot(gs * 100, vals, type = "l", lty = c(2, 1, 3), lwd = 2,
          col = cols, xlab = "Terminal growth (%)",
          ylab = if (i == 1) "Present value (EUR billion)" else "Present value (INR thousand crore)",
          main = if (i == 1) "Beiersdorf" else "Hindustan Unilever", bty = "l")
  abline(v = 3, col = "grey80", lty = 3)
  legend("topleft", paste0("WACC ", formatC(100*waccs, digits = 2, format = "f"), "%"),
         bty = "n", col = cols, lty = c(2, 1, 3), lwd = 2, cex = .85)
}
invisible(dev.off())
print(valuation, row.names = FALSE)
