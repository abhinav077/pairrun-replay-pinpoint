<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | users | Server CPU | 117 ms | 119 ms | +7% (+9 ms) (−4% … +26%) | Inconclusive |
| ❔ | group | TTFB | 3 ms | 4 ms | +4% (±0 ms) (−10% … +36%) | Inconclusive |

ℹ️ Environment drift: LCP in "home" fell with run order on both sides (τ −0.60 base, −0.72 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: FCP in "home" fell with run order on both sides (τ −0.62 base, −0.73 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "users" fell with run order on PR only (τ −0.48), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ LCP in "group" fell with run order on PR only (τ −0.53), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "group" fell with run order on PR only (τ −0.50), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ "home" failed in 10 memory runs; their pairs were left out of the memory check.

ℹ️ Memory growth in "home" wasn't compared: 0 memory run pairs finished on both sides, and it needs 2.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +1% (+2 ms) (−3% … +4%) | 10.0% |
| ✅ | home | TTFB | −3% (±0 ms) (−17% … +11%) | 27.3% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Server CPU | −3% (−6 ms) (−15% … +7%) | 23.0% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | −2% (−2 ms) (−5% … +3%) | 10.0% |
| ✅ | users | TTFB | +6% (±0 ms) (−6% … +15%) | 16.2% |
| ✅ | users | Main-thread CPU | +1% (+2 ms) (−1% … +3%) | 5.0% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | group | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | +2% (+2 ms) (−2% … +5%) | 10.0% |
| ✅ | group | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | group | Server CPU | −3% (−3 ms) (−14% … +9%) | 18.0% |
| ✅ | group | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | group | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `7ad5fcabf32e60768a687c009414633632aebf01` at merge base `7ad5fca`; PR: `7ad5fcabf32e60768a687c009414633632aebf01` at `7ad5fca`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 24 min 38 s · raw samples: `result.json in the pairrun-results artifact`
</details>
