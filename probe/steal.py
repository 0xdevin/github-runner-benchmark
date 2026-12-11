"""Reads the sampler's lines and prints, per 30 s, the share of all CPU time that was steal and the busy
vCPUs (busy = not idle and not iowait, steal included), with the pressure and dirty memory."""
import sys
rows = []
for line in open(sys.argv[1]):
    p = line.strip().split("|")
    t = float(p[0]); f = [int(x) for x in p[1].split()[1:]]
    kv = dict(x.split("=", 1) for x in p[2:] if "=" in x)
    rows.append((t, f, kv))
if len(rows) < 2: sys.exit("too few samples")
t0 = rows[0][0]
print("t_s,steal_pct_of_all,busy_vcpus,steal_vcpus,cpu_psi,io_psi,dirty_mb")
i = 0
while i < len(rows) - 1:
    j = i
    while j < len(rows) - 1 and rows[j][0] - rows[i][0] < 30: j += 1
    a, b = rows[i], rows[j]
    d = [y - x for x, y in zip(a[1], b[1])]
    tot = sum(d[:8]) or 1
    dt = b[0] - a[0]
    hz = tot / dt / max(1, (sum(d[:8]) and 1))
    idle = d[3] + d[4]
    # jiffies per second across all CPUs / 100 = vCPUs worth of time
    busy = (tot - idle) / dt / 100
    steal = d[7] / dt / 100
    print(f"{b[0]-t0:.0f},{100*d[7]/tot:.1f},{busy:.2f},{steal:.2f},{b[2].get('cpu_psi','')},{b[2].get('io_psi','')},{int(b[2].get('dirty_kb') or 0)//1024}")
    i = j
