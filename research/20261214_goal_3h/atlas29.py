"""Integer address catalogue from R29. A superset for every shape, not an optimum proof."""
from heapq import heappop, heappush
from itertools import permutations
from fractions import Fraction as Q
from bisect import bisect_right
from math import isqrt
import argparse


def children(abc, s):
    d = sum(abc) + 2*s
    for j in range(3):
        yield j, abc[:j]+(d,)+abc[j+1:], s+sum(abc)-abc[j]


class Catalogue:
    """The parent pointers in ref are implicit integer IDs, with -1 for no parent."""
    def __init__(self, N):
        assert N >= 1
        self.N = N
        self.h = []
        self.ref = []
        self.index = {}
        queue = [(4, -1, -1, (0, 1, 1), 1)]
        while len(self.h) < N or queue[0][0] <= 35*self.h[N-1]:
            d, parent, j, abc, s = heappop(queue)
            assert d == sum(abc)+2*s
            i = len(self.ref)
            self.h.append(d)
            self.ref.append((parent, j))
            self.index[parent, j] = i
            for k, child, r in children(abc, s):
                heappush(queue, (sum(child)+2*r, i, k, child, r))
        assert self.h[N-1] <= (N+1)**2
        self.length = [0]+[bisect_right(self.h, 35*x) for x in self.h[:N]]

    def ref_word(self, index):
        digits = []
        while index:
            index, j = self.ref[index]
            digits.append('012'[j])
        return ''.join(reversed(digits))

    def eligible(self, m, word):
        index = 0
        for j in word:
            index = self.index.get((index, int(j)))
            if index is None:
                return False
        return index < self.length[m]

    def l_size(self, m):
        # Fix the sorted ordering of the external obstacles.
        return m + 2*sum(self.length[m//i] for i in range(1, m+1))

    def w_size(self):
        # Raw count, including repeated occurrences from the two q ranges.
        n = self.N
        total = self.l_size(n)
        factor = 1
        for i in range(1, n+1):
            m = min(n, 1+n//factor)
            total += 2*(1 if m == 1 else self.l_size(m))
            if i % 3 == 0 and factor <= n:
                factor *= 3
        return total

    def eligible_l(self, m, word):
        # a,b,c sorted. Main chain retains a,b. At a switch the remaining
        # original obstacle comes first, then c_old, c_new.
        j = len(word)-len(word.lstrip('2'))
        if j >= m:
            return False
        if j == len(word):
            return True
        rest = word[j+1:]
        # New disk replaces slot 0 or 1, old c is slot 2.
        mapping = "201" if word[j] == "0" else "021"
        return self.eligible(m//(j+1), (mapping[int(k)] for k in rest))

    def eligible_w(self, q, i, word):
        if not 1 <= i <= self.N:
            return False
        if q >= Q(1, 2):
            return self.eligible(self.N//i, word)
        m = min(self.N, 1+self.N//(3**((i-1)//3)))
        return not word if m == 1 else self.eligible_l(m, word)


def check(N):
    a = Catalogue(N)

    def pop_prefix(queue, check_address, advance):
        boundary = None
        j = 0
        while boundary is None or queue[0][0] == boundary:
            row = heappop(queue)
            check_address(*row)
            advance(queue, *row)
            j += 1
            if j == N:
                boundary = row[0]
        return j

    def step(queue, d, i, word, abc, s):
        for k, child, r in children(abc, s):
            heappush(queue, (sum(child)+2*r, i, word+str(k), child, r))

    count_l = count_w = shapes_l = shapes_w = 0
    for abc in [(0, 1, j*j) for j in (1, 2, 4, 10, 25, 70, 1000, 10**12)] + [
            (i, j, k) for i in range(1, 9) for j in range(i, 13)
            for k in range(j, 55) if isqrt(i*j+i*k+j*k)**2 == i*j+i*k+j*k]:
        s = isqrt(sum(abc[i]*abc[(i+1)%3] for i in range(3)))
        def check_l(d, i, word, abc, s):
            assert a.eligible_l(N, word), (d, word, N)
        count_l += pop_prefix([(sum(abc)+2*s, 0, '', abc, s)], check_l, step)
        shapes_l += 1

    for f in (Q(1, 10**8), Q(1, 3), Q(1, 2), Q(7, 10), Q(70, 99),
              Q(71, 100), Q(4, 5), Q(98, 99), Q(999999, 10**6)):
        q = f*f
        # One copy of each side suffices. Duplicate the weight by adding a label.
        def check_w(d, label, word, abc, s):
            if abc:
                assert a.eligible_w(q, label//3, word), (d, q, word, label, N)
            else:
                assert label//3 <= N
        def advance(queue, d, label, word, abc, s):
            if abc:
                step(queue, d, label, word, abc, s)
                return
            heappush(queue, (d/q, label+3, '', (), 0))
            for side in (1, 2):
                heappush(queue, (d*(1+f)**2, label+side, '', (0, d*q, d), d*f))
        count_w += pop_prefix([(1/q, 3, '', (), 0)], check_w, advance)
        shapes_w += 1
    for idx in range(len(a.ref)):
        assert a.eligible(N, a.ref_word(idx))
    print('N', N, 'H(35 h_N)', len(a.ref), 'sorted L table', a.l_size(N),
          'W table before merging', a.w_size(), 'L shapes/addresses', shapes_l,
          count_l, 'W shapes/addresses', shapes_w, count_w, 'PASS', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('sizes', type=int, nargs='*', default=[1, 5, 20, 100, 500])
    for n in parser.parse_args().sizes:
        check(n)

