# SMC Equity Pre-Trade Checklist

A single-page equity watchlist and pre-trade analysis dashboard for evaluating potential swing setups. The app combines Yahoo Finance market data, explainable trend and liquidity rules, pre-trade risk checks, position sizing, and trade outcome tracking.

The application is self-contained in [`SMC Equity Checklist.html`](SMC%20Equity%20Checklist.html). It does not require a build step or package installation.

## Features

- Watchlist management with ticker and company-name fields
- Qualified, pending, and rejected status filters
- Light and dark themes
- Yahoo Finance chart-data analysis
- Direct, AllOrigins proxy, and Jina mirror fallback sources
- Market structure, moving-average, momentum, volume, and support/resistance checks
- Explainable trade-quality scorecard
- Pre-trade risk gate and projected open-risk calculation
- Conservative and aggressive trade-plan profiles
- Risk/reward position sizing calculator
- Trade setup, outcome, realized-R, and alert-quality logging
- Dashboard KPIs for win rate, expectancy, alert quality, and rejected-to-qualified conversion
- Browser local-storage persistence
- JSON export

## Requirements

- A modern browser such as Chrome, Edge, or Firefox
- Internet access for Yahoo Finance data analysis
- JavaScript enabled

No server or third-party account is required.

## Getting Started

### Quick launch on Windows

Run `Launch-SMC-Checklist.bat`, or use the **SMC Pre-Trade Checklist** shortcut created on the Windows Desktop.

The launcher opens `SMC Equity Checklist.html` in the default browser.

### Manual launch

1. Open `SMC Equity Checklist.html` in a modern browser.
2. Add a ticker with **+ Add Ticker**.
3. Select the ticker in the watchlist.
4. Use **Analyze With Yahoo** to fetch and evaluate one symbol.
5. Use **Analyze All** to scan every symbol in the watchlist.

If it is not opened through a local web server, use **File > Open** or drag the HTML file into the browser.

For the most consistent browser behavior, optionally serve the folder locally:

```powershell
cd C:\Users\aladi\VScode_Projects\SMC_Pre-Trade-Checklist
py -m http.server 8000
```

Then open `http://localhost:8000/SMC%20Equity%20Checklist.html`.

## Using the Dashboard

### Watchlist

Use **All**, **Qualified**, **Pending**, or **Rejected** to filter symbols. Select a card to view its analysis, or use its delete control to remove it.

**Reset Demo Data** restores the sample PLTR, AMD, and TSLA watchlist. It replaces the current watchlist.

### Analysis

The analysis view reports price, moving averages, volume, support/resistance, trend checks, qualification rules, KPI history, and the pre-trade risk gate.

Market-data attempts are made in this order:

1. Yahoo Direct
2. AllOrigins proxy
3. Jina mirror

The source, success state, and reliability status are retained with the ticker data. A failure is shown in the ticker notes and status bar.

### Risk/Reward Calculator

Enter:

- Account size
- Risk percentage
- Entry price
- Stop price
- Target price

The calculator immediately shows risk amount, stop distance, share count, position value, reward, R multiple, capital usage, and total risk.

Qualified plans offer conservative and aggressive profile choices. **Apply To Risk/Reward Calculator** copies the selected plan levels into the calculator.

### Risk Gate

The gate checks sizing, per-trade risk, daily-loss-risk proxy, projected open risk, correlated exposure, and data reliability. The app uses conservative default limits:

| Check | Default limit |
|---|---:|
| Per-trade risk | 1.5% |
| Daily-loss proxy | 2.0% |
| Open risk | 6.0% |
| Correlated positions | 3 |
| Minimum reliability | 45 |
| Minimum liquidity ratio | 70% |

The daily-loss value is currently a per-trade-risk proxy. Realized profit and loss for earlier trades is not tracked automatically.

## Data Persistence and Export

The app stores its state in browser `localStorage` under the key:

```text
smc-equity-checklist.v1
```

Stored data includes the watchlist, theme, filter, selected ticker, detail tab, risk settings, trade logs, and market-analysis snapshots.

Use **Export JSON** to download `smc-equity-checklist-export.json`. The export includes the watchlist and app metadata.

Clearing browser site data removes the saved state. Private browsing and restrictive storage policies may prevent persistence.

## External Services

Market data is fetched from Yahoo Finance. The app may also contact AllOrigins or Jina when direct Yahoo access fails. These services receive ticker symbols and Yahoo chart URLs as part of the requests.

The app loads Google Fonts for its interface. It may make font requests to Google unless the fonts are cached or network access is unavailable.

The app does not transmit watchlist data to an application server or database.

## Troubleshooting

### Yahoo analysis fails

- Verify internet and DNS access.
- Try the ticker again; Yahoo rate limits or temporary outages can affect requests.
- Confirm that the symbol is valid and supported by Yahoo Finance.
- Open the Yahoo quote link for the selected ticker.
- If direct access is blocked by browser or network CORS rules, the app attempts both fallback sources.

### Browser storage does not persist

- Check that local storage is allowed for the current site.
- Avoid private or isolated browsing sessions.
- Do not clear site data if the existing watchlist should be retained.

### Fonts do not load

The interface falls back to system sans-serif, monospace, and condensed fonts if Google Fonts is unavailable.

## Limitations and Disclaimer

This tool is a decision-support dashboard, not an exchange feed, broker, or investment advisory system. Yahoo-derived values can be delayed, incomplete, or unavailable. Results, qualification statuses, and risk gates do not guarantee profitable trades or account safety.

Always verify market data and applicable exchange rules independently. Manually account for existing realized losses, commissions, slippage, liquidity, earnings, corporate actions, and any other material trading constraints.
