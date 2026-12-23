<!-- pairrun -->
## pairrun · ⚠️ 4 warnings · ❔ 1 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | group | Server CPU | 107 ms | 136 ms | +30% (+32 ms) (+10% … +51%) | Slower |
| ⚠️ | home · open | Requests | 0× | 1× | `GET /api/v2/services` | New request |
| ⚠️ | users · open | Requests | 0× | 1× | `GET /api/v2/services` | New request |
| ⚠️ | group · open | Requests | 0× | 1× | `GET /api/v2/services` | New request |
| ❔ | home | TTFB | 4 ms | 4 ms | +6% (±0 ms) (−3% … +20%) | Inconclusive |
| ℹ️ | home · open | Requests | 1× | 0× | `GET /api/v2/services?serviceName` | Removed request |
| ℹ️ | users · open | Requests | 1× | 0× | `GET /api/v2/services?serviceName` | Removed request |
| ℹ️ | group · open | Requests | 1× | 0× | `GET /api/v2/services?serviceName` | Removed request |

ℹ️ Environment drift: LCP in "home" fell with run order on both sides (τ −0.65 base, −0.74 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Environment drift: FCP in "home" fell with run order on both sides (τ −0.67 base, −0.72 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ "home" failed in 10 memory runs; their pairs were left out of the memory check.

ℹ️ Memory growth in "home" wasn't compared: 0 memory run pairs finished on both sides, and it needs 2.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−6 ms) (−3% … +1%) | 5.0% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −3% (−10 ms) (−7% … ±0%) | 10.0% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−3% … +1%) | 5.0% |
| ✅ | home | Server CPU | −5% (−11 ms) (−12% … ±0%) | 18.2% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−4% … +4%) | 10.6% |
| ✅ | users | TTFB | −9% (±0 ms) (−23% … +1%) | 26.1% |
| ✅ | users | Main-thread CPU | −1% (−3 ms) (−3% … +1%) | 5.0% |
| ✅ | users | Server CPU | −10% (−13 ms) (−21% … −1%) | 17.2% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | group | LCP | ±0% (+2 ms) (±0% … +1%) | 5.0% |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | ±0% (±0 ms) (−3% … +3%) | 10.0% |
| ✅ | group | TTFB | −4% (±0 ms) (−10% … +2%) | 11.6% |
| ✅ | group | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | group | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | group | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- group · open: base `diagnostics/group-base-134.step-1.png`, PR `diagnostics/group-pr-135.step-1.png`
- group · members: base `diagnostics/group-base-134.step-2.png`, PR `diagnostics/group-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `2a878de432f7dd2315a0793c935952e842ec0fa0` at merge base `2a878de`; PR: `870d07388ff05fa2f0abc41acfaa26c369c5e128` at `870d073`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 25 min 41 s · raw samples: `result.json in the pairrun-results artifact`
</details>
