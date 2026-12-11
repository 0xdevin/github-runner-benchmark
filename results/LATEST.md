# Latest run

[Run 48747802506](https://github.com/0xdevin/github-runner-benchmark/actions/runs/48747802506), 2026-12-11T08:46Z, push, note: after the small runner image and new spares (#714, #716).

### This run

**noop**: Empty job: start and the smallest bill

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 16.0s | 18.0s | 0.0s | $0.0060 | 4 vCPU, 15.3 GB, Intel(R) Xeon(R) 6975P-C |
| `quietrobot-2cpu` | 1/1 | 5.0s | 9.0s | 14.0s | 0.0s | $0.0003 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 27.0s | 8.0s | 35.0s | 0.0s | $0.0042 | 4 vCPU, 15.6 GB, AMD EPYC |

**small-test**: Express 5.1.0: clone, npm ci, npm test

| Runner | Jobs ok | Wait to start | Job run (GitHub) | Queued to done | Our timed work | test step | Cost per job | Machine seen |
|---|---|---|---|---|---|---|---|---|
| `ubuntu-latest` | 1/1 | 2.0s | 17.0s | 19.0s | 4.5s | 2.1s | $0.0060 | 4 vCPU, 15.6 GB, AMD EPYC 9V45 96-Core Processor |
| `quietrobot-2cpu` | 1/1 | 37.0s | 33.0s | 70.0s | 8.3s | 4.0s | $0.0018 | 2 vCPU, 3.8 GB, AMD EPYC |
| `quietrobot-performance-4cpu` | 1/1 | 6.0s | 21.0s | 27.0s | 7.1s | 3.3s | $0.0032 | 4 vCPU, 15.6 GB, AMD EPYC |

