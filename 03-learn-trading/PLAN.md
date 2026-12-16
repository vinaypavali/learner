# Learn Trading: finding a real edge — Plan

Started: 2026-12-16 (planned) · Status: **planned, starts after skill 02 is done** · Theory budget: 7 hrs (+13 hrs practice = 20)
Track: **Algo trading career**: 02 MQL5 EA development → **03 Learn Trading (edge research)** → 04 Production ops

> **Scope: learning only.** This folder is for learning the edge-research *process*. Production strategies and
> production EAs live in a **separate project folder/repo** outside `learner`.

## Why I'm learning this
I already know trading and prop-firm basics. I'm here for two things:
1. **Pro-level algos:** turn observations and intuition into EAs with a proven edge, then deploy them on an MT5 VPS.
2. **A statistical manual model:** test the *same* strategies for manual trading (scalping or day trading, whichever
   the data supports), with every trade stored in one backtest database, so I trade from statistics, not feelings.

## The backbone: 5 stages to a real edge
| Stage | What it means | Pro additions (learned in theory) | Exit gate |
|-------|---------------|-----------------------------------|-----------|
| 1. **Observe** | Watch the market and note what repeats. A *clue*, not an edge | Write each observation down: market, session, context, chart. Most clues die later, and that's normal | One clue written as a hypothesis |
| 2. **Make it objective** | Rules precise enough that anyone gets the same trades | Full spec: regime filter, setup, trigger, entry, SL, TP, management, no-trade rules. "Two-person test": two people apply it to the same charts and get identical trades | Spec v1 passes the two-person test |
| 3. **Test** | 300+ trades across regimes: entry, target, SL | Include **costs** (spread, commission, slippage). Avoid look-ahead bias. Keep an untouched **out-of-sample** period. Judge by expectancy in R, profit factor, max DD and losing streaks, not win rate | Positive expectancy after costs, in- **and** out-of-sample |
| 4. **Break it** | Other assets, small changes to entry/TP/SL: a stress test | Look for a **plateau** (nearby parameters also work), not a spike. Walk-forward. Monte Carlo trade reshuffle for drawdown/streak risk. Check it fits **prop rules** (daily loss vs worst day) | Survives most variations, with no single-parameter "magic" |
| 5. **Forward test** | Live/demo for 100 trades. Still works → solid edge | Compare forward stats with the backtest (same expectancy band?). Define **kill criteria in advance** | Forward results inside the expected range |
| (6) **Monitor** | Edges decay. Keep tracking after going live | Rolling stats vs baseline; retire the strategy when kill criteria hit | Ongoing |

## Target performance level ("good enough")
Take **one** observation through stages 1–4 with full evidence in the trades database, start stage 5 (forward
tracking running on demo), and write a **strategy research report**: keep or kill, with numbers.
Stage 5 needs *calendar* time (100 trades), so it keeps running after the 20 h are spent.

## 80/20 breakdown
| # | Core sub-skill (the 20%) | Why it matters | Theory hrs |
|---|--------------------------|----------------|-----------:|
| 1 | The edge pipeline: expectancy, why most ideas die, how a research desk works | The mindset that separates pros from gamblers | 1 |
| 2 | From observation to objective spec (rules, regime filter, no-trade conditions) | Untestable ideas waste months | 1 |
| 3 | Trading statistics: R-multiples, expectancy, profit factor, max DD, streaks, sample size | Reading results correctly | 1.5 |
| 4 | Backtesting without lying to yourself: costs, biases, overfitting, in/out-of-sample, regimes | Most "edges" are backtest errors | 1.5 |
| 5 | Breaking a strategy: sensitivity plateaus, other assets, walk-forward, Monte Carlo, prop-rule fit | Robust vs lucky | 1 |
| 6 | Forward testing, kill criteria, edge decay; manual execution as a statistical model (scalp vs day trade) | From backtest to real trading | 1 |

Skipped on purpose: machine learning, portfolio optimisation, options/derivatives theory, order-flow microstructure,
fundamental analysis. Learn them only if a strategy needs them.

## Tools (decided 2026-12-16)
- **MT5 Strategy Tester** (real ticks) with test EAs written using skill 02.
- **Manual chart replay** for manual backtests (same rules, executed by me).
- **One trades database (SQLite)**: test EAs write trades via MQL5's built-in `Database*` functions; manual trades
  are logged into the same tables. Columns include strategy, version, mode (backtest / manual / forward),
  symbol, timeframe, times, direction, entry, SL, TP, exit, R, costs, regime tags.

## Theory schedule (Phase 1: finish all of these before any practice)
Each session includes a realistic example from a prop/quant desk (quant researcher, risk manager, PM, trader).
| Session | Topic | Hrs | Done |
|---------|-------|----:|:----:|
| 1 | The edge pipeline and how a research desk works | 1 | |
| 2 | Observation → objective strategy spec | 1 | |
| 3 | Statistics that matter | 1.5 | |
| 4 | Honest backtesting: costs, biases, overfitting, out-of-sample | 1.5 | |
| 5 | Breaking it: robustness and prop-rule fit | 1 | |
| 6 | Forward testing, kill criteria, manual statistical model; cheat sheet + self-test | 1 | |

## Practice projects (Phase 2: starts only after all theory is done)
Private learning repo `edge-lab` (in `D:\pavali\practice\edge-lab`), worked the company way (issues → branches → PRs).
| # | Project | Stage | Status |
|---|---------|-------|--------|
| 0 | `edge-lab` repo + SQLite trades schema + MT5 tester workflow | setup | todo |
| 1 | Observation journal: 10 clues, pick 1 | 1 | todo |
| 2 | Strategy spec v1 + two-person test | 2 | todo |
| 3 | Manual replay backtest (100 trades) + test EA (300+ trades, with costs) → stats report | 3 | todo |
| 4 | Break it: other symbols, parameter grid, regime split, Monte Carlo, prop-rule check | 4 | todo |
| 5 | Forward-test tracking on demo (algo + manual) into the same DB | 5 | todo |
| 6 | Strategy research report: keep or kill, with evidence | all | todo |

## Done when
- [ ] Theory sessions 1–6 done (≤ 7 h)
- [ ] Projects 0–4 and 6 done; project 5 running
- [ ] Research report written for one idea
