<!-- pairrun -->
## pairrun · ⛔ 3 regressions · ⚠️ 1 warning · ❔ 3 inconclusive · ✅ 17 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | home | LCP | 550 ms | 816 ms | +47% (+256 ms) (+43% … +50%) | Regression |
| ⛔ | users | LCP | 432 ms | 712 ms | +65% (+280 ms) (+63% … +66%) | Regression |
| ⛔ | group | LCP | 438 ms | 718 ms | +64% (+282 ms) (+63% … +66%) | Regression |
| ⚠️ | home | FCP | 232 ms | 500 ms | +112% (+259 ms) (+100% … +120%) | Slower |
| ❔ | users | TTFB | 4 ms | 4 ms | +8% (±0 ms) (−8% … +21%) | Inconclusive |
| ❔ | users | Main-thread CPU | 179 ms | 185 ms | +3% (+5 ms) (±0% … +6%) | Inconclusive |
| ❔ | users | Server CPU | 86 ms | 116 ms | +10% (+9 ms) (−8% … +37%) | Inconclusive |

🖼️ **home:** LCP element `div.w-full.h-16 > div.mr-4.text-xl > div.flex.items-center > div.flex.items-center` (the same on base)

🖼️ **users:** LCP element `div.flex.min-h-0 > div.flex.flex-col > div > h2.text-2xl.font-bold` (the same on base)

🖼️ **group:** LCP element `div.flex.min-h-0 > div.flex.flex-col > div > h2.text-2xl.font-bold` (the same on base)

🐢 **home** · slower on the server: `GET /api/configuration` 2 ms → 301 ms

🐢 **users** · slower on the server: `GET /api/configuration` 1 ms → 302 ms

🐢 **group** · slower on the server: `GET /api/configuration` 1 ms → 302 ms

ℹ️ 1 pair left out: the CPU speed check just before it was more than 20% off this run's usual speed, so the machine was busy with something else.

ℹ️ LCP in "home" fell with run order on PR only (τ −0.59), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" fell with run order on PR only (τ −0.58), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.51 base, −0.52 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "home" wasn't checked: no link on /serviceMap/DEFAULT leads back to /, where the flow starts.

<details><summary>17 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | TTFB | +5% (±0 ms) (−18% … +17%) | 28.2% |
| ✅ | home | Main-thread CPU | −1% (−3 ms) (−3% … +1%) | 5.0% |
| ✅ | home | Server CPU | −7% (−12 ms) (−15% … +2%) | 13.4% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−7% … +4%) | 10.0% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | −2% (−2 ms) (−7% … +2%) | 10.0% |
| ✅ | group | TTFB | −3% (±0 ms) (−14% … +7%) | 22.3% |
| ✅ | group | Main-thread CPU | −3% (−7 ms) (−6% … +1%) | 5.5% |
| ✅ | group | Server CPU | +4% (+4 ms) (−12% … +17%) | 18.9% |
| ✅ | group | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | group | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open: base `diagnostics/home-base-126.step-1.png`, PR `diagnostics/home-pr-127.step-1.png`
- users · open: base `diagnostics/users-base-130.step-1.png`, PR `diagnostics/users-pr-131.step-1.png`
- users · search: base `diagnostics/users-base-130.step-2.png`, PR `diagnostics/users-pr-131.step-2.png`
- group · open: base `diagnostics/group-base-134.step-1.png`, PR `diagnostics/group-pr-135.step-1.png`
- group · members: base `diagnostics/group-base-134.step-2.png`, PR `diagnostics/group-pr-135.step-2.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `7ad5fcabf32e60768a687c009414633632aebf01` at merge base `7ad5fca`; PR: `1620c5123931c4f814e12d82e438d5aeb88277c4` at `1620c51`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 19 min 44 s · raw samples: `result.json in the pairrun-results artifact`
</details>
