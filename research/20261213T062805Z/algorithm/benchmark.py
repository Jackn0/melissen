"""Run from the launch directory with python3 -B -m algorithm.benchmark."""
import gc
import json
import platform
import signal
import time
from decimal import localcontext
from statistics import median

from greedy import make_input, construct, solve
from algorithm.verify import certificate
from algorithm.bounds import CoverageSum


def timed(f, trials):
    times = []
    for _ in range(trials):
        gc.collect()
        start = time.perf_counter()
        obj = f()
        times.append(time.perf_counter()-start)
        del obj
    return median(times)


def main():
    # Keep this standalone benchmark bounded; no background processes.
    if hasattr(signal, "alarm"):
        signal.alarm(150)
    source = make_input("sides", [3,4,5])
    result = {"os":platform.system(), "architecture":platform.machine(),
              "python":platform.python_version(), "sides":[3,4,5],
              "digits_output":40, "times":"median seconds, no JSON or SVG I/O",
              "runs":[]}
    for n in [100, 300, 1000, 3000, 10000, 30000, 100000]:
        count = 3 if n <= 10000 else 1
        row = dict(n=n, samples=count)
        with localcontext() as ctx:
            ctx.prec = 40+18+source["guard"]+len(str(n))
            row["decimal_order"] = timed(lambda: construct(source,n,False), count)
            row["exact_order"] = timed(lambda: construct(source,n,True,CoverageSum()), count)
        if n <= 1000:
            data = solve("sides",[3,4,5],n)
            row["separate_certify"] = timed(lambda: certificate(data),count)
        result["runs"].append(row)
    print(json.dumps(result,indent=2))


if __name__ == "__main__":
    main()

