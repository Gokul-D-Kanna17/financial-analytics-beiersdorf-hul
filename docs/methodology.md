# Methodology and reconciliation

## Financial statement comparison

The analysis uses two comparative periods for each company so growth is calculated within the same issuer, accounting boundary and currency. Figures are consolidated and expressed in EUR millions or INR crore. Comparisons across companies use ratios; the table does not compare the absolute magnitude of values with different units.

- **Horizontal:** latest-period revenue, assets and total equity divided by the prior-period figure, minus one.
- **Vertical:** equity divided by closing assets. Net margin uses consolidated profit for the year over revenue. Beiersdorf’s EBIT margins are calculated separately for reported EBIT and EBIT excluding special factors. The filing-backed table does not assume HUL’s archived EBIT definition is directly comparable.
- **Returns:** group net profit divided by year-end assets or total equity, retaining the original denominator convention. These are not returns based on average capital or equity attributable only to owners.
- **Working capital:** current assets divided by current liabilities; trade receivables days estimated as year-end trade receivables divided by total revenue times 365.
- **Cash investment:** operating cash flow less gross purchases of property, plant, equipment and intangibles. This is a comparable presentation proxy, not a reconstruction of unlevered FCFF. Beiersdorf’s reported free cash flow instead adds the *net investing cash flow* and therefore includes securities movements and other flows.
- **Segment mix:** latest segment sales divided by group revenue; growth is nominal year over year. This is not external market share, and issuer organic growth may differ.

## Peer comparison

**Henkel** is a useful directional comparator because its activities include consumer brands and adhesives. In CY2024 Henkel reported €21.59bn sales and €2.83bn EBIT, a **13.12%** reported EBIT margin, close to Beiersdorf’s **13.14%** reported margin. Beiersdorf’s 13.91% adjusted margin should not be compared to Henkel’s reported margin without disclosing the basis.

**ITC** provides an Indian market reference, but not a group-level profitability benchmark for HUL. Its FY2024–25 release puts revenue growth in its FMCG–Others segment at **4.8%**, versus **1.98%** growth in HUL’s consolidated revenue from operations. Those scopes differ: the rates give context but do not rank like-for-like growth. ITC group continuing operations had ₹73,464.55 crore gross revenue and ₹24,024.83 crore EBITDA. Its tobacco mix, gross revenue definition and discontinued hotel operations make the group EBITDA margin unsuitable for a direct HUL EBIT comparison. The original DAX, NIFTY and global FMCG averages remain in the archive as unverified study estimates rather than comparator data.

## Valuation timing

The archival code actually has eight forecast cash flows: four flat years followed by four years of 3% growth. It also adds the historical cash flow at time zero and discounts a terminal value by four years before placing it in period nine, effectively discounting it for 13 periods. The report describes a ten-year forecast, but the code structure is retained faithfully for reproduction.

The timing-only scenario discounts positive future cash flows in years 1–8, excluding the historical cash flow. Terminal value at year 8 is year-8 cash flow times (1 + terminal growth), divided by (WACC minus terminal growth); this balance is discounted once, over eight periods. Rates with WACC less than or equal to terminal growth are rejected. The sensitivity grid holds the explicit growth path fixed and changes only WACC and the perpetuity growth assumption.

| Historical model input | Beiersdorf | HUL |
|---|---:|---:|
| Base cash flow, original study | €1,105m | ₹10,600 crore |
| WACC | 6.03% | 11.10% |
| Explicit growth in years 5–8 / baseline terminal growth | 3% / 3% | 3% / 3% |
| Study share count (not audited as a point-in-time diluted count) | 250m | 2,350m |

The currency calculation divides EUR millions by millions of shares, and first multiplies INR crore by ten to obtain millions before dividing by millions of shares. The timing-aligned PV divided by study shares is reported only to explain the scale of the timing change. To estimate actual equity value would require clean FCFF, a supportable WACC and forecast, a consistent cash/debt and other claims bridge, and an appropriate diluted share count. None is inferred here.

**Dividends:** use the Gordon growth method with the original stated dividend, beta, risk-free rate and market return inputs. Required return = risk-free rate + beta × (market return − risk-free rate). The outputs are extremely sensitive to the spread between return and growth, especially the 0.45 percentage-point spread for Beiersdorf. The HUL ₹42 input is not represented as audited total dividends; the FY2024–25 issuer disclosure includes a special dividend.

**Bonds:** value the original assumed annual coupons plus principal at stated yields, per 100 face. Without instrument identifiers and dated market quotes, these are pricing examples, not evidence of live yields or company credit risk.
