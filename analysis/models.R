filing_ratios <- function(x) {
  x <- x[order(x$company, x$period_end), ]
  annual_growth <- function(values) ave(values, x$company, FUN = function(z)
    c(NA_real_, 100 * (z[-1] / head(z, -1) - 1)))
  data.frame(x[c("company", "period_end", "currency_unit")],
    revenue_growth_pct = annual_growth(x$revenue),
    asset_growth_pct = annual_growth(x$assets),
    equity_growth_pct = annual_growth(x$equity),
    equity_to_assets_pct = 100 * x$equity / x$assets,
    roa_year_end_pct = 100 * x$profit / x$assets,
    roe_year_end_pct = 100 * x$profit / x$equity,
    net_margin_pct = 100 * x$profit / x$revenue,
    ebit_margin_pct = 100 * x$reported_ebit / x$revenue,
    adjusted_ebit_margin_pct = 100 * x$adjusted_ebit / x$revenue,
    cash_capex_pct = 100 * x$ppe_and_intangible_capex / x$revenue,
    asset_turnover_year_end = x$revenue / x$assets,
    current_ratio = x$current_assets / x$current_liabilities,
    trade_receivables_days_proxy = 365 * x$receivables / x$revenue,
    cfo_less_cash_capex = x$operating_cash_flow - x$ppe_and_intangible_capex)
}

validate_dcf <- function(fcf, wacc, g, terminal_g) {
  params <- c(fcf, wacc, g, terminal_g)
  if (length(params) != 4L || any(!is.finite(params)) || fcf <= 0 ||
      wacc <= 0 || wacc <= terminal_g || min(g, terminal_g) <= -1)
    stop("Require positive cash flow and discount rate, valid growth and WACC above terminal growth.")
}

original_dcf <- function(fcf, wacc, g) {
  validate_dcf(fcf, wacc, g, g)
  flows <- c(fcf, rep(fcf, 4), fcf * (1 + g)^(1:4))
  terminal <- tail(flows, 1) * (1 + g) / (wacc - g)
  sum(c(flows, terminal / (1 + wacc)^4) / (1 + wacc)^(0:9))
}

timing_dcf <- function(fcf, wacc, g, terminal_g = g) {
  validate_dcf(fcf, wacc, g, terminal_g)
  flows <- c(rep(fcf, 4), fcf * (1 + g)^(1:4))
  periods <- seq_along(flows)
  forecast_pv <- sum(flows / (1 + wacc)^periods)
  terminal <- tail(flows, 1) * (1 + terminal_g) /
    (wacc - terminal_g) / (1 + wacc)^length(flows)
  list(forecast = forecast_pv, terminal = terminal, total = forecast_pv + terminal)
}

dividend_value <- function(dividend, r, g) {
  if (r <= g) stop("Required equity return must exceed perpetual growth.")
  dividend * (1 + g) / (r - g)
}

bond_price <- function(coupon, yield, years, face = 100) {
  stopifnot(years >= 1, years == as.integer(years), yield > -1)
  sum(coupon / (1 + yield)^seq_len(years)) + face / (1 + yield)^years
}
