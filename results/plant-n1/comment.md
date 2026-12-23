<!-- pairrun -->
## pairrun · ⛔ 1 regression · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | users · search | Database | 0× | 40× · 22 ms | `select * from user_group where id in (select distinct(user_group_id) from user_group_member where member_id = ?)` · during `GET /api/user` | N+1 queries (MySQL) |
| ❔ | users | Server CPU | 125 ms | 166 ms | +46% (+58 ms) (+10% … +67%) | Inconclusive |

📍 **users · search** · N+1 queries (MySQL) `select * from user_group where id in (select distinct(user_group_id) from user_group_member where member_id = ?)` → `user/src/main/java/com/navercorp/pinpoint/user/service/UserServiceImpl.java:88` *(called from your diff)*

🐢 **users** · slower on the server: `GET /api/user` (`UserController.getUserBySearchKey`, `web/src/main/java/com/navercorp/pinpoint/web/authorization/controller/UserController.java:103`) 5 ms → 28 ms

ℹ️ LCP in "home" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "users" fell with run order on base only (τ −0.51), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ "home" failed in 10 memory runs; their pairs were left out of the memory check.

ℹ️ Memory growth in "home" wasn't compared: 0 memory run pairs finished on both sides, and it needs 2.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | −1% (−4 ms) (−4% … +2%) | 5.3% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | −2% (−4 ms) (−7% … +5%) | 11.0% |
| ✅ | home | TTFB | −7% (±0 ms) (−16% … +4%) | 16.1% |
| ✅ | home | Main-thread CPU | −2% (−5 ms) (−4% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −2% (−4 ms) (−11% … +7%) | 14.1% |
| ✅ | home | Requests in all | 68, unchanged (every run) | any change in every run |
| ✅ | home | Queries in all | 1, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | users | LCP | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | users | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | users | FCP | −2% (−2 ms) (−4% … +3%) | 10.0% |
| ✅ | users | TTFB | −2% (±0 ms) (−12% … +8%) | 15.0% |
| ✅ | users | Main-thread CPU | +1% (+2 ms) (−2% … +3%) | 5.0% |
| ✅ | users | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | users | Queries in all | 2 → 42 (see the table above) | +5 queries or +20% in a step, in every run |
| ✅ | group | LCP | ±0% (+1 ms) (−1% … +1%) | 5.0% |
| ✅ | group | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | group | FCP | ±0% (±0 ms) (−7% … +3%) | 10.0% |
| ✅ | group | TTFB | −2% (±0 ms) (−14% … +19%) | 29.8% |
| ✅ | group | Main-thread CPU | ±0% (−1 ms) (−2% … +1%) | 5.0% |
| ✅ | group | Server CPU | +1% (+1 ms) (−16% … +21%) | 31.7% |
| ✅ | group | Requests in all | 28, unchanged (every run) | any change in every run |
| ✅ | group | Queries in all | 3, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `fe9ee0132ce3a1d5271d16b999d733df0fc9366c` at merge base `fe9ee01`; PR: `a6e09a0ecfb121ce9892bc5a86940302eb4d95a6` at `a6e09a0`. Started with Docker Compose; the side not being measured was paused.
Server spans: MySQL queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 24 min 56 s · raw samples: `result.json in the pairrun-results artifact`
</details>
