# Beyond ten discs

[Main theorem](../T/Ten.lean) · [中文导读](#中文导读) · [13 discs](20261213T062805Z/atlas/THIRTEEN.md) · [One ninth](20261214_goal_3h/R36_NINTH.md) · [Exact algorithms](20261214_poly/REPORT.md)

These are computer-assisted mathematical manuscripts, source code and research records. They have **no end-to-end Lean proof**. A successful program run checks particular computations within the argument. The reductions, coverage arguments and implementations also require independent mathematical review. The main Lean proof through ten discs does not assume these manuscripts.

## Two different ways to bound the greedy range

Let $R$ be the inradius and $g_i$ the greedy radii in descending order. For a triangle $T$, define

$$
M_K(T)=\#\{i:g_i\ge R/K\}.
$$

The [fixed-count argument](20261213T062805Z/FINITE.md) covers **every triangle through 13**. The [radius argument](20261214_goal_3h/R36_NINTH.md) applies as long as $g_N\ge R/9$. Together the manuscripts give the sufficient condition $N\le\max(13,M_9(T))$. The two tests can give different answers on the same triangle.

| Side lengths | $M_9$ | Combined greedy range | $M_{160}$ for the structural algorithm |
| --- | ---: | ---: | ---: |
| 1, 1, 1 | 13 | 13 | 415 |
| 3, 4, 5 | 11 | 13 | 477 |
| 32, 33, 33 | 11 | 13 | 401 |
| 2, 3, 4 | 14 | 14 | 552 |
| 1, 10, 10 | 40 | 40 | 1,785 |
| 1, 100, 100 | 384 | 384 | 16,610 |

[Exact heap comparison](20261214_counts/check_heap.py) · [Saved output](20261214_counts/check_heap.log) · [Download the offline counter](https://raw.githubusercontent.com/Jackn0/melissen/main/research/20261214_counts/index.html)

**Why do these counts grow?** In a sharp corner the ratio of two consecutive discs tangent to both walls tends to one. For any prescribed $N$, a sufficiently narrow triangle has $M_9\ge N$. In a fixed triangle, $N\pi g_N^2\le\operatorname{area}(T)$, so every fixed positive radius threshold eventually fails.

### The finite argument

The [contact reduction](../CONTACT_THEOREM.md) and [angle-deficit construction](../ANGLE_DEFICIT.md) organize competitors by triangulations. The manuscripts decompose them along separating triangles and compare the smaller regions first. At a hypothetical first failure at thirteen, deleting any disc forces its radius to exceed $g_{13}$. This leaves a more restricted family of contact graphs and angle ranges to check.

* [Twelve-disc reduction and interval bounds](20261213T062805Z/atlas/FAST.md) · [Thirteenth step](20261213T062805Z/atlas/THIRTEEN.md)
* [Checker for triangle roots](20261213T062805Z/atlas/fast.cpp) · [Review of the thirteenth step](20261213T062805Z/review/THIRTEEN.md) · [Checkpoint checker](20261213T062805Z/review/thirteen_log.py)

The recorded triangle-root runs for sizes 5–13 cover 6,070,759 rooted graphs and 1,854,203,314 terminal boxes. That count alone cannot certify the geometric reduction. For a separate formal result, [Lean’s finite formula](../T/FiniteValue.lean) computes what greedy achieves through thirteen. Bounding arbitrary competitors at eleven through thirteen remains outside that Lean theorem.

### The radius argument

At threshold $t$, charge a packing $P$ only for the excess

$$
V_t(P)=\sum_{r\in P}\max(0,r^2-t^2).
$$

At the first failed prefix of length $n$, take $t=g_n$. Deletion would force every competing radius above $t$. This would produce a strict excess over the full greedy tree. In a gap bounded by three mutually tangent obstacles, at most one of them straight and the finite radii at most $R$, the second greedy radius is at most $R/9$. Hence at $t\ge R/9$ at most one greedy disc contributes positive excess in that gap. The manuscript combines this fact with comparisons for corner gaps and irreducible roots.

[Previous eighth bound](20261213T062805Z/apex/EIGHTH.md) · [Ninth bound and flat limits](20261214_goal_3h/R36_NINTH.md) · [Review and dependencies](20261214_goal_3h/REVIEW.md)

## Exact construction with more discs

**Greedy candidate.** With unit-cost real arithmetic and comparisons, updating a heap of gaps produces an $N$-disc greedy layout in $O(N\log N)$ time and $O(N)$ space. The bit cost of exact comparisons and optional verification of all pairs is separate. No claim of optimality for unrestricted $N$ follows from this running time.

**Structural algorithm.** The [template argument](20261214_structure/REPORT.md) and its [extension](20261214_goal_3h/R31_L160.md) assert that if $g_N\ge R/160$, some global maximizer can be decomposed into blocks of at most $B=10^{600}$ new discs. For rational inputs of bit length $L$, the [dynamic programming argument](20261214_poly/REPORT.md) then gives a theoretical $(N+L)^{O_B(1)}$ bit bound. The specialized recurrence uses $O_B(N)$ operations when fixed-template solutions and algebraic comparisons have unit cost. The hidden constants depend on $B$. The implementation is a small-instance prototype. The enormous universal bound has no practical implementation here.

**Why 401 appears.** The [counting argument](20261214_counts/COUNTS.md) gives $\min_T M_{160}(T)=401$, with equality for sides 32, 33, 33. Thus the structural manuscript applies uniformly through 401 and farther on some shapes. This is a count for a **radius test**, with no assertion that greedy is universally optimal at 401. [Integer checker](20261214_counts/verify401.py) · [Output](20261214_counts/verify401.log)

**Remaining obstacle.** Give oversized blocks a total budget $K$ counting all new discs in blocks larger than $B$. The proposed exact bound is $2^{O_B(K)}(N+L)^{O_B(1)}$. Taking $K=N$ permits exponential time. Proving the existence of an optimum with $K=O(\log N)$ for every input would make this approach polynomial. The [obstruction](20261214_poly/REPORT.md) and [further attempts](20261214_goal_3h/RESEARCH-LOG.md) explain why that step is open. A [special case with two small angles](20261214_dense/REPORT.md) has additional hypotheses.

## Run the construction

Use the following commands from the **repository root** with Python 3.10+ and assertions enabled. The zip application is self-contained. Its [build script](20261214_goal_3h/pack9.py) reuses the earlier [source code](20261213T062805Z/algorithm) and updates the radius criterion.

~~~sh
mkdir -p outputs
python3 -B research/20261214_goal_3h/melissen9.pyz --sides 1 10 10 -n 40 --certify --out outputs/forty
python3 -B research/20261214_goal_3h/melissen9.pyz verify outputs/forty/layout.json --compare outputs/forty/certificate.json
~~~

[Layout](20261214_goal_3h/demo/layout.svg) · [Centres and radii](20261214_goal_3h/demo/layout.json) · [Symbolic certificate](20261214_goal_3h/demo/certificate.json)

This example has area about 4.2706158967. Step 40 passes the ninth test. Step 41 falls below it, so this test is silent at 41. The certificate distinguishes the ideal greedy discs from a slightly shrunken rational witness. Optimality messages from this program rely on the manuscripts.

### Recheck the evidence

~~~sh
(cd research/20261213T062805Z && python3 -B validation/check.py --sha256)
(cd research/20261213T062805Z && python3 -B -m unittest -v validation.test_challenge && python3 -B review/example_check.py)
(cd research/20261214_goal_3h && python3 -B replay.py)
(cd research/20261214_counts && python3 -B verify401.py && python3 -B check_heap.py)
(cd research/20261214_counts && python3 -B test_counts.py)  # also requires Node.js
~~~

The first line checks the archived sources, examples and thirteen-disc records. For larger reruns see the [finite validation guide](20261213T062805Z/validation/README.md). To rebuild the principal interval checks of the later threshold work with a C++17 compiler and undefined-behaviour sanitizers, run

~~~sh
(cd research/20261214_goal_3h && python3 -B replay.py --full --jobs 2)
~~~

This rerun does not redo the earlier thirteen-disc search. For the exact prototype and its optional Z3 dependency, see [instructions](20261214_poly/README.md), [tests](20261214_poly/tests.py) and [sample output](20261214_poly/t4.json). Some older stand-alone Lean lemmas use 4.8.0. They prove selected steps only.

## 中文导读

* [固定圆数](20261213T062805Z/atlas/THIRTEEN.md)对任意三角形给出至十三圆的计算机辅助论证。先读[有限归约](20261213T062805Z/FINITE.md)，再看[第十三圆审查](20261213T062805Z/review/THIRTEEN.md)。十一至十三圆的全局上界还未在 Lean 闭合。
* [九分之一前缀](20261214_goal_3h/R36_NINTH.md)按半径判断。把内切圆半径记作 $R$，第 $N$ 个贪心半径记作 $g_N$。只要 $g_N\ge R/9$，该手稿给出此前所有前缀的贪心最优性。与固定圆数结果合并，保证范围是 $N\le\max(13,M_9)$。[计数方法](20261214_counts/COUNTS.md)给出从三边求 $M_9$ 的方法。
* [有界模板](20261214_structure/REPORT.md)及[其扩展](20261214_goal_3h/R31_L160.md)讨论 $g_N\ge R/160$ 时的另一种精确构造。对有理输入，[参数化算法](20261214_poly/REPORT.md)给出理论多项式位复杂度。模板常数极大，程序只演示小规模求解。401 是所有三角形在该半径门槛下的最小计数，不能用它断言 401 圆贪心普遍最优。
* [研究总览](20261214_goal_3h/REPORT.md) · [逐轮记录](20261214_goal_3h/RESEARCH-LOG.md) · [交叉复核](20261214_goal_3h/REVIEW.md) · [反例检查](20261213T062805Z/validation/README.md) · [文献记录](20261213T062805Z/sources/SOURCES.md)

The dated directories preserve the original relative imports, exploratory failures and earlier conclusions. Temporary host paths were removed from selected notes and logs. A space in the Wronskian note prevents a mathematical coefficient from rendering as a link. The affected archive checksum entries were regenerated. The mathematical code and computational inputs are unchanged. Earlier progress statements describe their own stage.
