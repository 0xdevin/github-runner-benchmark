# All results

3 runs, 14 jobs, 2026-12-10T06:54Z to 2026-12-11T08:46Z, started at 3 different UTC hours (06, 07, 08). Median, then (10th–90th percentile) from 5 jobs up, else (lowest–highest). Method and caveats: README.md.

### Every run so far

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 10.5s (5.0–16.0) | 12.5s (7.0–18.0) | 0.0s (0.0–0.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.3/15.6 GB, AMD EPYC 9V74 80-Core Processor; Intel(R) Xeon(R) 6975P-C |
| `quietrobot-2cpu` | 2/2 | 25.0s (5.0–45.0) | 8.0s (7.0–9.0) | 33.0s (14.0–52.0) | 0.0s (0.0–0.0) | $0.0008 ($0.0003–$0.0013) | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 2/2 | 33.5s (27.0–40.0) | 8.5s (8.0–9.0) | 42.0s (35.0–49.0) | 0.0s (0.0–0.0) | $0.0050 ($0.0042–$0.0059) | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 28.0s | 7.0s | 35.0s | 0.0s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 16.0s (15.0–17.0) | 18.0s (17.0–19.0) | 4.2s (4.0–4.5) | 2.0s (1.9–2.1) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 2/2 | 31.5s (26.0–37.0) | 32.5s (32.0–33.0) | 64.0s (58.0–70.0) | 8.9s (8.3–9.6) | 3.9s (3.7–4.0) | $0.0016 ($0.0014–$0.0018) | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 2/2 | 12.5s (6.0–19.0) | 21.0s (21.0–21.0) | 33.5s (27.0–40.0) | 7.1s (7.1–7.2) | 3.3s (3.3–3.4) | $0.0040 ($0.0032–$0.0048) | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 29.0s | 32.0s | 61.0s | 8.1s | 3.7s | – | 2 vCPU, 3.8 GB, AMD EPYC |

