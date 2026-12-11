# All results

2 runs, 12 jobs, 2026-12-10T06:54Z to 2026-12-11T04:41Z, started at 2 different UTC hours (04, 06). Median, then (10th–90th percentile) from 5 jobs up, else (lowest–highest). Method and caveats: README.md.

### Every run so far

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 5.5s (5.0–6.0) | 7.5s (7.0–8.0) | 0.0s (0.0–0.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor; AMD EPYC 9V74 80-Core Processor |
| `quietrobot-2cpu` | 1/1 | 225.0s | 9.0s | 234.0s | 0.0s | $0.0059 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 118.0s | 7.0s | 125.0s | 0.0s | $0.0063 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 59.0s | 8.0s | 67.0s | 0.0s | $0.0080 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 28.0s | 7.0s | 35.0s | 0.0s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 16.5s (15.0–18.0) | 18.5s (17.0–20.0) | 5.2s (4.0–6.3) | 2.4s (1.9–2.9) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor; AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 158.0s | 32.0s | 190.0s | 11.0s | 4.0s | $0.0047 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 29.0s | 31.0s | 60.0s | 12.5s | 3.4s | $0.0030 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 65.0s | 22.0s | 87.0s | 7.3s | 3.3s | $0.0104 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 29.0s | 32.0s | 61.0s | 8.1s | 3.7s | – | 2 vCPU, 3.8 GB, AMD EPYC |

