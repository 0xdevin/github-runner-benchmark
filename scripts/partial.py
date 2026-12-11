#!/usr/bin/env python3
"""Merge a run of some benchmarks into each runner's stored results.

  partial.py <benchmarks> <store> <results dir>

<benchmarks> is the workflow's comma-separated benchmarks input and <store> is
results/v<version> in the gh-pages checkout. Each new sample replaces those
benchmarks in the stored sample with the same rep, and keeps everything else:
the other benchmarks, system info and queue times. The results directory is
then rewritten with every stored sample of each runner that ran, so
scripts/publish.sh stores them all. Runners without stored results are dropped.
"""

import json
import os
import shutil
import sys


def main(only, store, results_dir):
    keys = [k for k in only.split(",") if k]
    new = {}
    for root, _, names in os.walk(results_dir):
        for name in names:
            if name == "result.json":
                with open(os.path.join(root, name)) as f:
                    result = json.load(f)
                spec = result["spec"]
                new.setdefault(spec["slug"], {})[spec["rep"]] = result

    merged = {}
    for slug, by_rep in sorted(new.items()):
        path = os.path.join(store, f"{slug}.json")
        if not os.path.exists(path):
            print(f"{slug}: no stored results, so nothing to merge into")
            continue
        with open(path) as f:
            stored = json.load(f)
        for sample in stored:
            result = by_rep.get(sample["spec"]["rep"])
            if not result:
                continue
            for key in keys:
                # Runners a benchmark doesn't run on (Docker on Macs, Runloft and CircleCI) report nothing for it.
                if key in result["benchmarks"]:
                    sample["benchmarks"][key] = result["benchmarks"][key]
            sample.setdefault("updates", []).append({"benchmarks": keys, "github": result["github"],
                                                    "started_at": result["started_at"]})
        merged[slug] = stored
        print(f"{slug}: replaced {', '.join(keys)} in reps {', '.join(str(r) for r in sorted(by_rep))}")

    shutil.rmtree(results_dir)
    for slug, samples in merged.items():
        os.makedirs(os.path.join(results_dir, slug))
        with open(os.path.join(results_dir, slug, "samples.json"), "w") as f:
            json.dump(samples, f, indent=2)


if __name__ == "__main__":
    main(*sys.argv[1:])
