# Algo Trading — Plan

Started: 2026-12-14 · Status: active · Theory budget: 7 hrs (+13 hrs practice = 20)

> **Scope: learning only.** This folder is for learning to find an edge and build/deploy EAs. Production strategies
> and production EAs live in a **separate project repo** outside `learner`.

## Why I'm learning this
- To build **pro-level algos** from observations and intuition, prove they have a real edge, and deploy them on an
  MT5 VPS, as a career, not part-time.
- First target: FundingPips 1-Step accounts (other account types later). FundingPips allows full automation **only with
  your own EA, with proof of ownership** (source code, version-control history). Skill 01 (git) is that proof.

## The backbone: 5 stages to a real edge
| Stage | What it means | Pro additions (learned in theory) | Exit gate |
|-------|---------------|-----------------------------------|-----------|
| 1. **Observe** | Watch the market and note what repeats. A *clue*, not an edge | Write each clue down: market, session, context, chart. Most clues die later, and that's normal | One clue written as a hypothesis |
| 2. **Make it objective** | Rules precise enough that anyone gets the same trades | Full spec: regime filter, setup, trigger, entry, SL, TP, management, no-trade rules. If it can be coded as an EA, it's objective | Spec v1 coded without "it depends" |
| 3. **Test** | 300+ trades across regimes: entry, target, SL | **Costs** included (spread, commission, slippage), real-tick data, no look-ahead, an untouched **out-of-sample** period. Judge by expectancy in R, profit factor, max DD, losing streaks, not win rate | Positive expectancy after costs, in- **and** out-of-sample |
| 4. **Break it** | Other assets, small changes to entry/TP/SL: a stress test | Look for a **plateau** (nearby parameters also work), not a spike. Monte Carlo trade reshuffle for drawdown/streak risk. Check **prop-rule fit** (worst day vs daily loss limit) | Survives most variations, with no single "magic" setting |
| 5. **Forward test** | Live/demo for 100 trades. Still works → solid edge | Run on a VPS on demo; compare with the backtest's expected range; **kill criteria set in advance** | Forward results inside the expected range |
| (6) **Monitor** | Edges decay | Rolling stats vs baseline; retire the strategy when kill criteria hit | Ongoing |

## Target performance level ("good enough")
1. **One idea taken through stages 1–4** with every trade in the SQLite trades database, stage 5 running on a VPS
   demo account, and a **strategy research report** (keep or kill, with numbers).
2. **Final build test:** from a blank `.mq5` file in ≤ 2 hours: a new EA reusing my `PropGuard` risk module →
   compiles clean → backtests on real ticks → deployed on the VPS (demo) with readable logs. All in git, via PRs.

Stage 5 needs *calendar* time (100 trades), so forward testing keeps running after the 20 h are spent.

## 80/20 breakdown
| # | Core sub-skill (the 20%) | Why it matters | Theory hrs |
|---|--------------------------|----------------|-----------:|
| 1 | The edge pipeline: expectancy, why most ideas die, how a research desk works | The mindset that separates pros from gamblers | 1 |
| 2 | How MT5 runs an EA + MQL5 for programmers: events (`OnInit` `OnTick` `OnTimer` `OnTradeTransaction`), types, structs, classes, `#include`, `input` | Read and write real EA code | 1.5 |
| 3 | Market data and trading: `CopyRates`, indicator handles, new-bar detection, symbol maths (point, tick value, spread), `CTrade`, order types, retcodes | Correct signals, orders that execute | 1.5 |
| 4 | Observation → objective spec; trading statistics: R-multiples, expectancy, profit factor, max DD, streaks, sample size | Testable ideas, results read correctly | 1 |
| 5 | Honest testing and breaking it: Strategy Tester real ticks, costs, biases, overfitting, out-of-sample, plateaus, Monte Carlo | Most "edges" are backtest errors | 1 |
| 6 | Prop risk engineering (lot sizing, daily-loss/max-DD guard, news filter, banned strategies), forward testing, kill criteria, VPS deployment | One rule breach = account lost; from backtest to running 24/5 | 1 |

Skipped on purpose: manual trading, machine learning, Python bridge, DLLs, MQL4, custom drawn indicators,
portfolio optimisation, order-flow microstructure. Learn them only if a strategy needs them.

## Tools
- **MT5 + MetaEditor** (demo account), **Strategy Tester** on real ticks.
- **One trades database (SQLite)**: EAs write every trade via MQL5's built-in `Database*` functions. Columns include
  strategy, version, mode (backtest / forward), symbol, timeframe, times, direction, entry, SL, TP, exit, R, costs, regime tags.
- **Git + GitHub**: private learning repo `algo-lab`, worked the company way (issues → branches → PRs → releases).

## Theory schedule (Phase 1: finish all of these before any practice)
Each session includes a realistic example from a prop/quant desk (quant researcher, quant developer, risk manager, ops).
| Session | Topic | Resource | Hrs | Done |
|---------|-------|----------|----:|:----:|
| 1 | The edge pipeline and how a research desk works | | 1 | |
| 2 | How MT5 runs an EA + MQL5 for programmers | [MQL5 docs: Event handling](https://www.mql5.com/en/docs/event_handlers), [Language basics](https://www.mql5.com/en/docs/basis) | 1.5 | |
| 3 | Market data, symbol maths, trading with `CTrade` | [Timeseries](https://www.mql5.com/en/docs/series), [Trade functions](https://www.mql5.com/en/docs/trading) | 1.5 | |
| 4 | Observation → objective spec; statistics that matter | | 1 | |
| 5 | Honest testing and breaking it | [MQL5 docs: Testing](https://www.mql5.com/en/docs/runtime/testing) | 1 | |
| 6 | Prop risk engineering, forward testing, VPS deployment; cheat sheet + self-test | FundingPips help centre + rules sheet below | 1 | |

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
| # | Project | Stage | Status |
|---|---------|-------|--------|
| 0 | **Setup:** MT5 demo + MetaEditor, `algo-lab` repo linked into the MT5 data folder, SQLite trades schema | setup | todo |
| 1 | **Hello EA + `PropGuard.mqh`:** events, new-bar detection; % risk lot sizing, daily-loss and max-DD guard (close all + stop), news window, spread filter | build | todo |
| 2 | **Observe → spec:** observation journal (10 clues → pick 1), strategy spec v1 | 1–2 | todo |
| 3 | **Test:** strategy EA v1 writing trades to SQLite; 300+ trades on real ticks with costs; in-/out-of-sample stats report | 3 | todo |
| 4 | **Break it:** other symbols, parameter grid (plateau?), Monte Carlo, prop-rule check | 4 | todo |
| 5 | **Harden + deploy + forward:** restart-safe state, retcodes, logs; VPS demo; forward trades into the same DB; tag `v1.0.0` | 5 | todo |
| 6 | **Research report** (keep or kill) + **final build test** (≤ 2 h from blank file) | all | todo |

⚠️ Demo accounts only during this skill. No paid challenge until a strategy has passed stages 1–5.

## Done when
- [ ] Theory sessions 1–6 done (≤ 7 h)
- [ ] Projects 0–5 done (stage 5 forward test running)
- [ ] Research report written; final build test passed
