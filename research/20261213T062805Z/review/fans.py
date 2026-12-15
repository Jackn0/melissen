"""Independent rooted triangulation generator by replacing small fans.

No flips, no graph libraries and no enumeration formula are needed for coverage.
The final DFS normal form and sort order match the compressed certificate format.
"""
from collections import Counter
from math import factorial
from hashlib import sha256
import sys


def index(faces):
    edges = {}
    for a,b,c in faces:
        edges[a,b] = c
        edges[b,c] = a
        edges[c,a] = b
    if len(edges) != 3*len(faces):
        raise ArithmeticError("Repeated directed edge")
    return edges


def normalize(faces):
    """Read the rooted map in the agreed trace serialization."""
    edges = index(faces)
    labels = dict(enumerate(range(3)))
    seen, out = set(), []
    def walk(i,j):
        z = edges.get((i,j))
        if z is None:
            return
        key = tuple(sorted((i,j,z)))
        if key in seen:
            return
        seen.add(key)
        if z not in labels:
            labels[z] = len(labels)
        out.append((labels[i],labels[j],labels[z]))
        walk(i,z)
        walk(z,j)
    walk(0,1)
    if len(out) != len(faces):
        raise ArithmeticError("Broken face traversal")
    return tuple(out)


def extend(faces, new):
    d = index(faces)
    owner = {(a,b):k for k,(x,y,z) in enumerate(faces)
             for a,b in ((x,y),(y,z),(z,x))}
    # Replace any fan of 1,2,3 triangles by the star of a new disk.
    # For d=3,4 each patch has several representations. Remove duplicates.
    patches = set()
    for a,b in d:
        path = [a,b]
        delete = set()
        for _ in range(3):
            c = d.get((a,path[-1]))
            if c is None or c in path:
                break
            delete.add(owner[a,path[-1]])
            path.append(c)
            patch = frozenset(delete)
            if patch in patches:
                continue
            patches.add(patch)
            next_faces = [f for k,f in enumerate(faces) if k not in delete]
            next_faces.extend((prev,cur,new) for prev,cur in zip([c]+path[:-1],path))
            yield normalize(next_faces)


def layers(end):
    previous = {((0,1,2),)}
    for n in range(1,end+1):
        layer = set()
        for f in previous:
            layer.update(extend(f,n+2))
        yield n, layer
        previous = layer


def no_peel(f, n):
    counts = Counter(x for face in f for x in face if x>=3)
    return all(counts[i] >= 4 for i in range(3,n+3))


def peel_shapes(f):
    faces = list(f)
    while True:
        degree = Counter(x for face in faces for x in face if x>=3)
        leaves = [i for i,d in degree.items() if d == 3]
        if not leaves:
            return len(degree)
        v = min(leaves)
        boundary = set(x for face in faces if v in face for x in face if x != v)
        if len(boundary) != 3:
            raise ArithmeticError("Invalid star")
        faces = [face for face in faces if v not in face] + [tuple(boundary)]


def graph_families(end, verbose=False):
    result = {}
    for n, layer in layers(end):
        expected = 2*factorial(4*n+1)//(factorial(n+1)*factorial(3*n+2))
        if expected != len(layer):
            raise ArithmeticError((n, len(layer), expected))
        keep = sorted(f for f in layer if no_peel(f,n))
        result[n] = keep
        if verbose:
            histogram = Counter(peel_shapes(f) for f in layer)
            digest = sha256(repr(keep).encode()).hexdigest()
            print("m",n,"all",len(layer),"trunks",len(keep),"by peeled size",dict(sorted(histogram.items())),
                  "trunk_sha256",digest,flush=True)
    return result


if __name__ == "__main__":
    graph_families(int(sys.argv[1]), True)
