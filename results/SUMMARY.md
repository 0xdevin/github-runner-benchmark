# All results

2 runs, 24 jobs, 2026-12-10T06:54Z to 2026-12-11T03:30Z, started at 2 different UTC hours (03, 06). Median, then (10th–90th percentile) from 5 jobs up, else (lowest–highest). Method and caveats: README.md.

### Every run so far

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 7.0s (5.0–9.0) | 9.0s (7.0–11.0) | 0.0s (0.0–0.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 9V74 80-Core Processor; INTEL(R) XEON(R) PLATINUM 8573C |
| `quietrobot-2cpu` | 1/1 | 25.0s | 7.0s | 32.0s | 0.0s | $0.0008 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 252.0s | 7.0s | 259.0s | 0.0s | $0.0129 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 17.0s | 9.0s | 26.0s | 0.0s | $0.0031 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 28.0s | 7.0s | 35.0s | 0.0s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 2/2 | 2.0s (2.0–2.0) | 16.0s (15.0–17.0) | 18.0s (17.0–19.0) | 5.2s (4.0–6.3) | 2.5s (1.9–3.0) | $0.0060 ($0.0060–$0.0060) | 4 vCPU, 15.6 GB, AMD EPYC 7763 64-Core Processor; AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 61.0s | 35.0s | 96.0s | 7.9s | 3.8s | $0.0024 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 271.0s | 31.0s | 302.0s | 11.5s | 3.2s | $0.0151 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 50.0s | 26.0s | 76.0s | 8.4s | 3.8s | $0.0091 | 4 vCPU, 15.6 GB, AMD EPYC |
| `quietrobot` | 1/1 | 29.0s | 32.0s | 61.0s | 8.1s | 3.7s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**build (cold cache)**: TypeScript 5.7.3: clone, npm ci, hereby local, npm cache missed

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | build step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 48.0s | 50.0s | 30.5s | 16.5s | $0.0060 | 4 vCPU, 15.6 GB, AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 130.0s | 90.0s | 220.0s | 57.9s | 31.9s | $0.0055 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 121.0s | 76.0s | 197.0s | 50.8s | 27.1s | $0.0098 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 18.0s | 70.0s | 88.0s | 49.2s | 25.5s | $0.0106 | 4 vCPU, 15.6 GB, AMD EPYC |

**v8-tooling**: V8 Web Tooling Benchmark 0.5.3, Node 22.23.1 (higher is better)

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | runs/s | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 215.0s | 217.0s | 198.8s | 17.18 | $0.0240 | 4 vCPU, 15.6 GB, AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 110.0s | 350.0s | 460.0s | 323.8s | 10.17 | $0.0115 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 1/1 | 90.0s | 295.0s | 385.0s | 273.2s | 11.15 | $0.0192 | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 50.0s | 296.0s | 346.0s | 279.4s | 10.75 | $0.0415 | 4 vCPU, 15.6 GB, AMD EPYC |

**docker**: docker build of a small Node app, no layer cache

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | build step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 20.0s | 22.0s | 3.6s | 1.7s | $0.0060 | 4 vCPU, 15.3 GB, Intel(R) Xeon(R) 6975P-C |
| `quietrobot-2cpu` | 0/1, 1 unsupported | 28.0s | – | – | – | – | – | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-4cpu` | 0/1, 1 unsupported | 233.0s | – | – | – | – | – | 4 vCPU, 7.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 0/1, 1 unsupported | 18.0s | – | – | – | – | – | 4 vCPU, 15.6 GB, AMD EPYC |

