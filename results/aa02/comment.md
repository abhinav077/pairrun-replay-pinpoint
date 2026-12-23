<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | group | TTFB | 4 ms | 4 ms | +6% (±0 ms) (−4% … +17%) | Inconclusive |

ℹ️ Environment drift: LCP in "home" fell with run order on both sides (τ −0.52 base, −0.51 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ FCP in "home" fell with run order on base only (τ −0.55), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "users" fell with run order on base only (τ −0.50), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ "home" failed in 10 memory runs; their pairs were left out of the memory check.

ℹ️ Memory growth in "home" wasn't compared: 0 memory run pairs finished on both sides, and it needs 2.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −3% (−6 ms) (−6% … +2%) | 10.0% |
| ✅ | home | TTFB | +4% (±0 ms) (−7% … +18%) | 24.8% |
| ✅ | home | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | ±0% (−1 ms) (−7% … +6%) | 10.0% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | +1% (+1 ms) (−2% … +4%) | 10.0% |
| ✅ | users | TTFB | ±0% (±0 ms) (−11% … +14%) | 21.6% |
| ✅ | users | Main-thread CPU | ±0% (+1 ms) (−2% … +2%) | 5.0% |
| ✅ | users | Server CPU | −1% (−2 ms) (−12% … +11%) | 19.1% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | group | LCP | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | ±0% (±0 ms) (−3% … +4%) | 10.0% |
| ✅ | group | Main-thread CPU | −1% (−1 ms) (−2% … ±0%) | 5.0% |
| ✅ | group | Server CPU | −8% (−10 ms) (−17% … +8%) | 21.8% |
| ✅ | group | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | group | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `7ad5fcabf32e60768a687c009414633632aebf01` at merge base `7ad5fca`; PR: `7ad5fcabf32e60768a687c009414633632aebf01` at `7ad5fca`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 21 min 48 s · raw samples: `result.json in the pairrun-results artifact`
</details>
