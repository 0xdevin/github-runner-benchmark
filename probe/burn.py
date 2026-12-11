"""Four busy workers for a fixed time. Prints, every 10 s, how many units of work all four did per second,
so the minute the work rate drops (a CPU quota running out) shows, and the rate after it."""
import hashlib, multiprocessing as mp, os, sys, time

SECS = int(sys.argv[1]) if len(sys.argv) > 1 else 600
WORKERS = int(sys.argv[2]) if len(sys.argv) > 2 else 4
WINDOW = 10

def work(q, stop_at):
    buf = os.urandom(4096)
    n, mark = 0, time.monotonic()
    while True:
        hashlib.sha256(buf).digest()
        n += 1
        if n % 2000 == 0:
            now = time.monotonic()
            if now - mark >= WINDOW or now >= stop_at:
                q.put((now, n))
                n, mark = 0, now
                if now >= stop_at:
                    return

if __name__ == "__main__":
    q = mp.Queue()
    start = time.monotonic()
    stop_at = start + SECS
    ps = [mp.Process(target=work, args=(q, stop_at)) for _ in range(WORKERS)]
    for p in ps: p.start()
    buckets = {}
    done = 0
    while done < WORKERS or not q.empty():
        try:
            t, n = q.get(timeout=1)
        except Exception:
            done = sum(1 for p in ps if not p.is_alive())
            continue
        b = int((t - start) // WINDOW)
        buckets[b] = buckets.get(b, 0) + n
        done = sum(1 for p in ps if not p.is_alive())
    for p in ps: p.join()
    print("window_end_s,hashes_per_s")
    for b in sorted(buckets):
        print(f"{(b + 1) * WINDOW},{buckets[b] / WINDOW:.0f}")
