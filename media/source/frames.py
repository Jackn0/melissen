"""Generate individual solutions for the animation using the exact prefix menu."""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from math import cos, pi
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'tools'))
from prefix_menu import solve


def triangle(i):
    # Periodic path through rational triangles. Put the full 3-4-5 example first.
    path = [(3000, 4000), (3880, 3650), (4470, 2780), (3800, 2150),
            (2800, 3500), (2100, 4550), (3000, 4000)]
    k, j = divmod(i, 22)
    w = (1 - cos(j * pi / 22)) / 2
    a, b = [round(x * (1 - w) + y * w) for x, y in zip(path[k], path[k+1])]
    return (a, b, 5000)


def frame(i):
    a, b, c = triangle(i)
    layout = solve((a,b,c), 10, 20)
    return dict(sides=[a/1000, b/1000, c/1000],
                apex=[float(v)/1000 for v in layout['vertices'][2]],
                circles=[[float(d[t])/1000 for t in ('x','y','r')] for d in layout['circles']])


if __name__ == '__main__':
    with ProcessPoolExecutor(max_workers=3) as pool:
        for d in pool.map(frame, range(132)):
            print(json.dumps(d), flush=True)
