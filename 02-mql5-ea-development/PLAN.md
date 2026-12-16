# MQL5 EA development — Plan

Started: 2026-12-14 · Status: active · Theory budget: 7 hrs (+13 hrs practice = 20)
Track: **Algo trading career**: **02 MQL5 EA development** → 03 Learn Trading (edge research, 5 stages) → 04 Production ops (multi-EA, VPS, monitoring)

## Why I'm learning this
- To build my **own** Expert Advisors in MQL5 for prop-firm accounts (FundingPips 1-Step first, other types later),
  the way a professional algo developer does: versioned, tested, risk-guarded, deployed on a VPS.
- FundingPips allows full automation **only with your own EA, with proof of ownership** (source code,
  version-control history). Skill 01 (git) is that proof.

## Target performance level ("good enough")
**Final test:** starting from a blank `.mq5` file, in ≤ 2 hours: build a new EA that reuses my
`PropGuard` risk module → compiles clean → backtests on real ticks with a readable report →
deployed on a VPS on a **demo** account, running, with logs I can read. All of it in git, through PRs.

## 80/20 breakdown
| # | Core sub-skill (the 20%) | Why it matters | Theory hrs |
|---|--------------------------|----------------|-----------:|
| 1 | How MT5 runs an EA: terminal, MetaEditor, events (`OnInit` `OnTick` `OnTimer` `OnDeinit` `OnTradeTransaction`), compile → `.ex5` | Everything hangs off the event model | 1 |
| 2 | MQL5 for programmers: types, arrays/series, structs, classes, `#include`, `input`, enums, errors | Read & write real EA code | 1.5 |
| 3 | Market data: `CopyRates`, indicator handles + `CopyBuffer`, new-bar detection, symbol properties (digits, point, tick value, spread) | Correct signals, correct maths | 1 |
| 4 | Trading: `CTrade`, order types, SL/TP, filling modes, netting vs hedging, magic numbers, retcodes, stops level | Orders that actually execute safely | 1.5 |
| 5 | **Prop-firm risk engineering:** % risk lot sizing, daily-loss guard, max-drawdown guard, news filter, prohibited strategies | One rule breach = account lost, however good the strategy | 1 |
| 6 | Testing & deployment: Strategy Tester (real ticks), reports, logs; VPS, restart safety, versioning/releases | From "works on my PC" to running 24/5 | 1 |

Skipped on purpose (later skills or never): strategy edge research, optimisation & walk-forward (→ 03),
multi-EA portfolio ops & monitoring (→ 04), MQL4, custom indicators with drawing, DLLs, Python bridge, ML.

## Theory schedule (Phase 1: finish all of these before any practice)
Each session includes a realistic example of how a prop/quant team does it (roles: quant researcher,
quant developer, risk manager, ops/DevOps).
| Session | Topic | Resource | Hrs | Done |
|---------|-------|----------|----:|:----:|
| 1 | How MT5 runs an EA + event model | [MQL5 docs: Event handling](https://www.mql5.com/en/docs/event_handlers) | 1 | |
| 2 | MQL5 language for programmers | [MQL5 docs: Language basics](https://www.mql5.com/en/docs/basis) | 1.5 | |
| 3 | Market data, indicators, symbol maths | [MQL5 docs: Timeseries](https://www.mql5.com/en/docs/series) | 1 | |
| 4 | Trading with `CTrade`, order lifecycle, retcodes | [MQL5 docs: Trade functions](https://www.mql5.com/en/docs/trading) | 1.5 | |
| 5 | Prop-firm risk engineering + FundingPips rules | FundingPips help centre + my rules sheet | 1 | |
| 6 | Strategy Tester, VPS deployment, releases; cheat sheet + self-test | [MQL5 docs: Testing](https://www.mql5.com/en/docs/runtime/testing) | 1 | |

## FundingPips rules sheet (fill from the **official** dashboard/help centre at purchase; review sites disagree)
| Rule | Value for my account | Source / date checked |
|------|----------------------|-----------------------|
| Account type & size | | |
| Daily loss limit (%, measured from?) | | |
| Max drawdown (%, static/trailing?) | | |
| Profit target | | |
| News rule (window, eval vs funded) | | |
| EA policy | Own EA allowed with proof of ownership; third-party EA only as trade/risk manager | help.fundingpips.com, 2026-12-14 |
| Prohibited strategies | HFT, tick scalping, latency/reverse arbitrage, gap trading, server spamming, hedging across accounts (verify) | |

## Practice projects (Phase 2: starts only after all theory is done)
All code lives in a **private repo `mt5-eas`**, worked the company way: issues → branches → PRs → review → releases.
| # | Project | What it gives me | Status |
|---|---------|------------------|--------|
| 0 | Setup: MT5 demo + MetaEditor, `mt5-eas` repo linked into the MT5 data folder | Professional workspace, git = proof of ownership | todo |
| 1 | **Hello EA**: events, new-bar detection, prints account & symbol info | First compile → run → log loop | todo |
| 2 | **`PropGuard.mqh`**: % risk lot sizing, daily-loss + max-DD guard (close all + stop), news window, spread filter | Reusable risk module for every future EA | todo |
| 3 | **Strategy EA v1**: a simple, well-known strategy (e.g. session range breakout) using PropGuard; backtest 2+ yrs real ticks | First complete EA | todo |
| 4 | **Hardening**: restart-safe state, retcode handling, input validation, structured logs, write every trade to SQLite (`Database*` functions) | Survives real-world failures; prepares skill 03's trades DB | todo |
| 5 | **Deploy**: VPS + demo account, run ≥ 1 week forward, read logs, tag release `v1.0.0` | Running 24/5 like a desk | todo |
| 6 | **Final test** (≤ 2 h from blank file) | Proves the skill | todo |

⚠️ Demo accounts only during this skill. No paid challenge until the strategy has passed skill 03's robustness tests.

## Done when
- [ ] Theory sessions 1–6 done (≤ 7 h)
- [ ] Projects 0–5 done
- [ ] Final test passed
