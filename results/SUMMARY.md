# All results

2 runs, 24 jobs, 2026-12-10T06:54Z to 2026-12-11T04:18Z, started at 2 different UTC hours (04, 06). Median, then (10th–90th percentile) from 5 jobs up, else (lowest–highest). Method and caveats: README.md.

### Every run so far

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 5.5s (5.0–6.0) | 7.5s (7.0–8.0) | 0.0s (0.0–0.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor; AMD EPYC 9V74 80-Core Processor |
| `quietrobot-2cpu` | 1/1 | 1406.0s | 8.0s | 1414.0s | 0.0s | $0.0353 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 1407.0s | 8.0s | 1415.0s | 0.0s | $0.0707 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 9084.0s | 8.0s | 9092.0s | 0.0s | $1.0910 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 28.0s | 7.0s | 35.0s | 0.0s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 17.5s (15.0–20.0) | 19.5s (17.0–22.0) | 5.2s (4.0–6.4) | 2.5s (1.9–3.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor; AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 1476.0s | 34.0s | 1510.0s | 8.2s | 3.9s | $0.0377 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 14274.0s | 31.0s | 14305.0s | 7.0s | 3.4s | $0.7153 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 1398.0s | 22.0s | 1420.0s | 7.3s | 3.4s | $0.1704 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 29.0s | 32.0s | 61.0s | 8.1s | 3.7s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**build (cold cache)**: TypeScript 5.7.3: clone, npm ci, hereby local, npm cache missed

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | build step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 3.0s | 60.0s | 63.0s | 42.6s | 25.1s | $0.0060 | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor |
| `quietrobot-2cpu` | 1/1 | 1577.0s | 93.0s | 1670.0s | 61.9s | 34.4s | $0.0418 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 1469.0s | 81.0s | 1550.0s | 54.3s | 27.9s | $0.0775 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 9125.0s | 68.0s | 9193.0s | 47.6s | 24.9s | $1.1032 | 4 vCPU, 15.6 GB, AMD EPYC |

**v8-tooling**: V8 Web Tooling Benchmark 0.5.3, Node 22.23.1 (higher is better)

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | runs/s | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 3.0s | 202.0s | 205.0s | 178.0s | 19.47 | $0.0240 | 4 vCPU, 15.3 GB, Intel(R) Xeon(R) 6975P-C |
| `quietrobot-2cpu` | 1/1 | 1448.0s | 443.0s | 1891.0s | 418.5s | 7.23 | $0.0473 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 13995.0s | 322.0s | 14317.0s | 288.4s | 10.57 | $0.7158 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 1397.0s | 368.0s | 1765.0s | 353.4s | 8.36 | $0.2118 | 4 vCPU, 15.6 GB, AMD EPYC |

**docker**: docker build of a small Node app, no layer cache

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | build step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 21.0s | 23.0s | 3.4s | 1.6s | $0.0060 | 4 vCPU, 15.3 GB, Intel(R) Xeon(R) 6975P-C |
| `quietrobot-2cpu` | 0/1, 1 unsupported | 1537.0s | – | – | – | – | – | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 0/1, 1 unsupported | 14246.0s | – | – | – | – | – | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 0/1, 1 unsupported | 9107.0s | – | – | – | – | – | 4 vCPU, 15.6 GB, AMD EPYC |

