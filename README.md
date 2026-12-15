# Melissen’s conjecture through ten discs in Lean

*Jackn0* · [中文说明](README.zh-CN.md) · [Theorem](T/Ten.lean) · [Reproduce](docs/verification.md) · [Beyond ten](research/README.md)

![The ten largest successive discs in a moving triangle, with covered area and radii by step](media/packing.gif)

How much of a triangle can you cover with ten discs of your choice? Start with the incircle. Each time, put the largest disc you can into the space that remains.

**For every nondegenerate Euclidean triangle and every count from one through ten, this greedy rule maximizes the total area.** Choose freely in a tie. A competitor may move all the discs at once, even the first one.

The project maintainer credits **GPT-6.3 Astra** with assistance in developing the proofs. The formalization builds on [Bence Hervay’s four-disc work](https://github.com/bence-hervay/malfatti). [Attribution and scope](#credits)

[Download the interactive demo](https://raw.githubusercontent.com/Jackn0/melissen/main/media/Melissen.html) · [Static example](tests/345-ten.svg) · [Certificate release](https://github.com/Jackn0/melissen/releases/tag/melissen-through-10-lean-4.34.1)

## The problem

The classical Malfatti optimization problem asks for three discs. [Melissen’s conjecture](https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/16-47/) asks whether greedy placement works for **every** positive integer $N$. This repository leaves that question open.

A feasible packing consists of closed discs contained in the triangle, with pairwise disjoint interiors. Tangencies are allowed. Write $R$ for the inradius, $g_i$ for the radius chosen at step $i$, and $r_i$ for the radii in any competing packing. The area claim is

$$
\pi\sum_{i=1}^N r_i^2 \leq \pi\sum_{i=1}^N g_i^2 .
$$

| Range | Result | Evidence |
| --- | --- | --- |
| $1\le N\le 10$ | Global optimality for every triangle and every greedy choice | [Lean 4.34.1](T/Ten.lean) |
| $1\le N\le 13$ | Explicit greedy radii and area, independent of ties | [Lean formula](T/FiniteValue.lean) |
| $11\le N\le 13$ | Global optimality for every triangle | [Computer-assisted proof manuscript](research/20261213T062805Z/atlas/THIRTEEN.md) |
| $g_N\ge R/9$ | Greedy optimality through step $N$, which may exceed 13 | [Computer-assisted proof manuscript](research/20261214_goal_3h/R36_NINTH.md) |
| $g_N\ge R/160$ | A theoretical exact polynomial-time construction for rational inputs, with a very large constant | [Structural argument](research/20261214_goal_3h/R31_L160.md) and [algorithm](research/20261214_poly/REPORT.md) |

The last three rows await independent review and lack an end-to-end Lean proof. The final row gives no further guarantee for greedy placement. [How these ranges differ](research/README.md)

## The formal statement

[`IndexedPacking.certified_ten`](T/Ten.lean) connects the proof to a [standalone problem statement](six/Independent/Statement.lean) that imports only Mathlib.

~~~lean
theorem certified_ten : AlwaysReachable ∧ AlwaysContinue ∧ Through 10 :=
  ⟨all_reachable,all_continue,through_ten⟩
~~~

The [first two clauses](T/Question.lean) hold at **every finite length**. Greedy sequences exist and any such prefix extends by one positive disc while preserving every earlier centre and radius. Only the optimality clause stops at ten. [VerifyTen.lean](tests/VerifyTen.lean) writes out the quantifiers again and checks the theorem against them.

## How the proof works

**Find the greedy value.** Scale $R$ to one. In a corner of angle $\alpha$, write $t=\tan((\pi-\alpha)/4)$. Moving down the chain of discs touching both sides multiplies the radius by $t^2$ each time. Smaller discs also fit in the side gaps. For the first thirteen steps, [181 candidates suffice](T/FiniteMenu.lean) across the whole triangle. [The choice theorem](T/ThirteenChoices.lean) deals with ties. Computing this value still leaves every other packing to compare against.

**Describe a maximizer.** Choose a rigid representative attaining the maximum. Its contacts with other discs and with the sides give a finite record. Lean checks the [boundary traversal](T/Front.lean), [reuse of equivalent branches](T/Subgraphs.lean) and [coverage for ten discs](T/Fast10/Complete.lean). The proof only needs one such representative to bound the maximum.

**Exclude a family at ten.** Let $G_j=\sum_{i=1}^j g_i^2$. Suppose a ten-disc packing beats $G_{10}$ by $\delta>0$. Delete any disc of radius $s$. The nine-disc theorem gives

$$
G_{10}+\delta-s^2\le G_9,\qquad s^2\ge g_{10}^2+\delta .
$$

[The ten-candidate bound](T/Threshold10.lean) and [the deletion argument](T/FirstTen.lean) force $125s^2>G_3$ for every disc in such a packing. If four discs were mutually tangent, their smallest radius $d$ and the other three radii $a,b,c$ would satisfy

$$
125d^2\le a^2+b^2+c^2\le G_3 .
$$

[The first inequality](T/Descartes.lean) comes from tangency, the second from three-disc optimality. That contradiction eliminates all these contact graphs together.

**Bound each remaining family.** Auxiliary discs may overlap along the prescribed contact edges. A [reverse comparison](six/Six/Reverse.lean) converts them into an upper bound. The proof subdivides the continuous space of triangle shapes, then uses [polynomial bounds](T/MicroProof.lean) over entire rectangles. Lean checks both the inequalities and the [assembly of all cases](T/Tab10/Sorted.lean). [Detailed derivation in Chinese](REPORT.md)

## Try it

With Python 3.10+ and the standard library, from the repository root, run

~~~sh
python3 -B tools/prefix_menu.py 3 4 5 10 --svg ten.svg
python3 -B tools/test_menu.py
~~~

The area is approximately **5.16308636** out of 6. The script compares radii exactly for rational sides and prints rounded coordinates. [Inspect the numbers](tests/345-ten.json). For larger $N$, try the [heap implementation](research/README.md#run-the-construction) or save [Melissen.html](media/Melissen.html) locally and open it in a browser. The demo is in Chinese and uses uniform guarantees by disc count.

## What to check

* The definition of feasibility, the time order and the quantified comparison are in [Statement.lean](six/Independent/Statement.lean). For an audit, start with the [explicit test](tests/VerifyTen.lean).
* The ten-disc derivation uses 11,892 project modules in `T/`. The original run used a fresh kernel replay at seven and incremental, grouped replay thereafter. [Coverage](logs/T-Ten.coverage) and [13,334 axiom queries](logs/T-Ten-axioms.log) are recorded separately from the [six-disc foundation](six/REVIEW.md).
* The recorded formal proof depends only on `propext`, `Classical.choice` and `Quot.sound`. The external search, diagrams and computational manuscripts are outside the theorem’s dependency graph. A reader still needs to check the mathematical statement and trust the Lean kernel and its execution environment.

~~~sh
python3 -B tools/restore.py 10    # download and hash-check the generated sources
bash verify.sh --records T.Ten    # inspect the recorded checks
bash verify.sh T.Ten              # rebuild, audit and replay with Lean
~~~

The first command downloads about 2.42 GB. The last can take many hours. [English verification guide](docs/verification.md) · [中文复现说明](REPRODUCE.md) · [Formal audit](REVIEW.md)

## Credits

The project maintainer reports that **GPT-6.3 Astra** assisted with the mathematical arguments, certificate construction and Lean formalization. This credit describes work on this project. It does not imply external peer review.

[Bence Hervay](https://github.com/bence-hervay) developed the upstream [Malfatti formalization](https://github.com/bence-hervay/malfatti/tree/30eb1dcb9c8e720dace16f857a967b0f4d967ed0). We use its fixed four-disc development and geometric infrastructure. The layout of this page also takes inspiration from that project. [Attribution and licensing](THIRD_PARTY.md) · [Animation source](media/source) · [Research archive](research/README.md)
