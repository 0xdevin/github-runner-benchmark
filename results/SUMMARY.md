# All results

2 runs, 8 jobs, 2026-12-10T06:54Z to 2026-12-11T06:21Z, started at 1 different UTC hours (06). Median, then (10th–90th percentile) from 5 jobs up, else (lowest–highest). Method and caveats: README.md.

### Every run so far

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 5.0s | 7.0s | 0.0s | $0.0060 | 4 vCPU, 15.6 GB, AMD EPYC 9V74 80-Core Processor |
| `quietrobot-2cpu` | 0/1 | – | – | – | – | – | – (never ran: refused or still queued at cancel) |
| `quietrobot-performance-4cpu` | 0/1 | – | – | – | – | – | – (never ran: refused or still queued at cancel) |
| `quietrobot` | 1/1 | 28.0s | 7.0s | 35.0s | 0.0s | – | 2 vCPU, 3.8 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 15.0s | 17.0s | 4.0s | 1.9s | $0.0060 | 4 vCPU, 15.6 GB, AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 0/1 | – | – | – | – | – | – | – (never ran: refused or still queued at cancel) |
| `quietrobot-performance-4cpu` | 0/1 | – | – | – | – | – | – | – (never ran: refused or still queued at cancel) |
| `quietrobot` | 1/1 | 29.0s | 32.0s | 61.0s | 8.1s | 3.7s | – | 2 vCPU, 3.8 GB, AMD EPYC |

