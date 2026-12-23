<!-- pairrun -->
## pairrun · ⛔ 3 regressions · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 19 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | home | LCP | 670 ms | 898 ms | +36% (+241 ms) (+33% … +39%) | Regression |
| ⛔ | users | LCP | 496 ms | 772 ms | +56% (+276 ms) (+54% … +57%) | Regression |
| ⛔ | group | LCP | 500 ms | 776 ms | +56% (+278 ms) (+54% … +57%) | Regression |
| ⚠️ | home | FCP | 342 ms | 574 ms | +71% (+241 ms) (+64% … +77%) | Slower |
| ❔ | home | Server CPU | 250 ms | 279 ms | +7% (+17 ms) (−3% … +17%) | Inconclusive |

📍 **home** · LCP +36% (+241 ms) (+33% … +39%), FCP → `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52` *(in your diff)*
📍 **users** · LCP +56% (+276 ms) (+54% … +57%) → `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52` *(in your diff)*
📍 **group** · LCP +56% (+278 ms) (+54% … +57%) → `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52` *(in your diff)*

🖼️ **home:** LCP element `div.w-full.h-16 > div.mr-4.text-xl > div.flex.items-center > div.flex.items-center` (the same on base)

🖼️ **users:** LCP element `div.flex.min-h-0 > div.flex.flex-col > div > h2.text-2xl.font-bold` (the same on base)

🖼️ **group:** LCP element `div.flex.min-h-0 > div.flex.flex-col > div > h2.text-2xl.font-bold` (the same on base)

🐢 **home** · slower on the server: `GET /api/configuration` (`FrontendConfigController.getProperties`, `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52`) 2 ms → 302 ms

🐢 **users** · slower on the server: `GET /api/configuration` (`FrontendConfigController.getProperties`, `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52`) 2 ms → 302 ms

🐢 **group** · slower on the server: `GET /api/configuration` (`FrontendConfigController.getProperties`, `web/src/main/java/com/navercorp/pinpoint/web/frontend/controller/FrontendConfigController.java:52`) 2 ms → 302 ms

ℹ️ LCP in "home" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "users" fell with run order on PR only (τ −0.55), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "home" wasn't checked: no link on /serviceMap/DEFAULT leads back to /, where the flow starts.

<details><summary>19 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | TTFB | −2% (±0 ms) (−16% … +11%) | 27.3% |
| ✅ | home | Main-thread CPU | ±0% (+1 ms) (−1% … +2%) | 5.0% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | ±0% (±0 ms) (−2% … +1%) | 10.0% |
| ✅ | users | TTFB | +3% (±0 ms) (−5% … +11%) | 13.2% |
| ✅ | users | Main-thread CPU | −1% (−4 ms) (−3% … +1%) | 5.0% |
| ✅ | users | Server CPU | +4% (+6 ms) (−8% … +14%) | 15.4% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | +2% (+4 ms) (±0% … +5%) | 10.0% |
| ✅ | group | TTFB | −2% (±0 ms) (−14% … +7%) | 17.9% |
| ✅ | group | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | group | Server CPU | −3% (−4 ms) (−14% … +17%) | 29.8% |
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

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, INTEL(R) XEON(R) PLATINUM 8573C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `fe9ee0132ce3a1d5271d16b999d733df0fc9366c` at merge base `fe9ee01`; PR: `aebb8d5c1af55aa25c06d649f4db7b69a08a4c6b` at `aebb8d5`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 25 min 32 s · raw samples: `result.json in the pairrun-results artifact`
</details>
