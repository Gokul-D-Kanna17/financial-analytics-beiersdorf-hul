# Financial performance and valuation: Beiersdorf AG and Hindustan Unilever

**Gokul Kanna Durairaj · Comparative financial analysis in R**

How can two consumer goods groups lead on different measures of financial performance, and how much of a discounted cash flow estimate depends on what happens after the explicit forecast? This study compares reported financial performance, working capital and segment mix, then reconciles the original valuation with a model that aligns cash flows to the period in which they occur.

## What the filings show

| Measure | Beiersdorf CY2024 | HUL FY2024–25 |
|---|---:|---:|
| Nominal revenue growth | 4.27% | 1.98% |
| Group net profit margin | 9.42% | 16.91% |
| Return on year-end equity | 10.92% | 21.51% |
| Current ratio | 1.74× | 1.33× |
| Receivables days proxy | 66.4 | 22.1 |

HUL had higher group profitability on these measures and a lower receivables days proxy. Beiersdorf had more current assets per unit of current liabilities. These are distinct observations: a higher current ratio does not imply faster customer collections, and the proxy uses closing trade receivables and total revenue, not average trade receivables and credit sales.

Beiersdorf’s Consumer business accounted for 82.9% of 2024 group sales; HUL’s largest segment, Home Care, accounted for 36.4% of FY2024–25 operations revenue. The different mix and reporting periods matter: Beiersdorf’s calendar year ended December 2024; HUL’s year ended March 2025. All ratios use local-currency amounts, not currency-converted revenue totals.

## Valuation: reproducing the report versus changing the timing

The original DCF totals divided by study share counts reproduce €111.74 and ₹447.41. The [reconciliation](docs/methodology.md#valuation-timing) shows why the implementation counts the base year as a future benefit and discounts the terminal value twice. Holding the original input assumptions fixed and correcting only the timing yields model present values of €33.55bn and ₹121,287 crore. At the study’s baseline growth and discount rates, the terminal component accounts for **78.9%** and **53.9%** of those totals, respectively.

Neither calculation is a price target: the cash flow inputs are not a consistently defined FCFF series, the discount rates are original study assumptions, and neither calculation bridges the modeled cash flow present value to equity. The dividend and bond outputs are separately reported as illustrations under original assumptions, not used to average an equity price or infer issuer credit quality.

![Present value by terminal growth and discount rate for each company](results/terminal_sensitivity.svg)

[Read the case study PDF](report/financial-performance-and-valuation.pdf) · [LaTeX source](report/financial-performance-and-valuation.tex)

[Read the methodology and peer comparison](docs/methodology.md) · [Trace the figures to their source filings](docs/sources.md)

## Reproduce

From the repository root with R installed:

```sh
Rscript tests/check.R
Rscript analysis/run.R
```

The main analysis uses base R and writes tables plus a valuation sensitivity chart under `results/`. Pass a different output directory as the first argument if desired. The calculations do not require a live API.

- `data/`: filing extracts, segment and peer data, and a separate table of valuation assumptions
- `analysis/`: reusable financial calculations and entry point
- `docs/`: methodology, assumptions, source references and corrections
- `report/`: standalone case study and LaTeX source; compile with `latexmk -pdf report/financial-performance-and-valuation.tex`
- `results/`: generated tables and chart
- `tests/`: checks against the archived outputs, a closed-form perpetuity, and source-backed ratios
- `archive/`: author’s original R script, with the student identifier removed from its header; this optional script requires `knitr` and is retained for comparison, not as the validated analytical pipeline

Historical analytical case study. Not investment advice.
