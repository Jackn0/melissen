# Angle-deficit construction for arbitrary N

This note gives a second, constructive description of the finite contact-graph
reduction in `CONTACT_THEOREM.md`. It is a paper proof in this research record;
the full theorem has not been formalized in Lean. It yields an exact finite
maximum formula and a convergent way to draw each candidate. It does not give
a short elementary closed form or an efficient algorithm in N.

## Candidate graphs and the formula

Let the physical triangle have vertices V_1,V_2,V_3, angles a_1,a_2,a_3,
and side lengths L_ij=|V_iV_j|. Wall vertex w_i represents the side opposite
V_i. Set c=L_12. For each N, enumerate the finite set G_N of simple plane
triangulations with N labelled disk vertices and three labelled wall vertices
w_1,w_2,w_3, where w_1w_2w_3 is the designated outer face. This outer-face
condition is essential: merely requiring the three wall vertices to be
mutually adjacent admits the triangular-bipyramid graph K5 minus the
disk-disk edge for N=2. Its two disk vertices lie on opposite sides of the
wall triangle, and its formal angle equations are degenerate; it cannot
describe two disks inside the triangle. The cyclic order at every vertex is
part of the data. An interior face
has one of three types: three disk vertices, two disk vertices and one wall,
or one disk and two walls. The last type is a corner face.

For positive radii r_i, define the disk angle contributed at vertex i by a
face f containing it:

* If f has disk vertices i,j,k, set
  `theta_i^f = 2 asin sqrt(r_j r_k / ((r_i+r_j)(r_i+r_k)))`.
* If f has disk vertices i,j and one wall, set
  `theta_i^f = 2 atan sqrt(r_j/r_i)` and
  `theta_j^f = pi-theta_i^f`.
* If f contains disk i and physical corner V_a with angle a_a, set
  `theta_i^f = pi-a_a`. Its two wall vertices are w_b,w_c.

For every disk vertex let

    K_i(u) = 2 pi - sum_{f containing i} theta_i^f,   r_i = exp(u_i).

There is a unique solution of K(u)=0 modulo adding the same constant to every
u_i. Normalize it by sum_i u_i=0 and write its radii as
r_i(G;a_1,a_2,a_3).
The solution can be found by the convergent iteration

    u^(0) = 0,
    u^(t+1) = u^t - K(u^t)/N.

For side V_1V_2 (wall w_3), list the disks incident to w_3 in order
i_1,...,i_m from V_1 to V_2 and put

    L_G = r_i1 cot(a_1/2)
          + 2 sum_{j=1}^{m-1} sqrt(r_ij r_i(j+1))
          + r_im cot(a_2/2).

Then the maximum total area in the given triangle is

    pi c^2 max_{G in G_N} (sum_i r_i(G;a_1,a_2,a_3)^2)
                      / L_G^2.                                  (1)

Although (1) is not a finite elementary expression for general N, it is a
finite graph maximum of uniquely specified numbers. Each graph gives a
concrete drawing by the construction below. The value scales by c^2, as it
must; the normalized answer depends only on the triangle angles.

For N=1 the only graph is the incircle, and (1) gives its usual area. For
N=2 the three winning-graph candidates put one disk in a triangle corner and
the other incenter. At corner V_a with angle a_a, the corner disk's angle equation is
`pi-a_a + 4 atan sqrt(R/r)=2 pi`, so
`r/R=cot^2((pi+a_a)/4)=(1-sin(a_a/2))/(1+sin(a_a/2))`. Taking the largest of the
three candidates selects a smallest-angle corner, recovering the two-disk
formula in `two_circle/README.md`.

## Why each graph has one radius solution

Each face's disk angles sum to pi, except a corner face at V_a with angle
a_a, whose single disk angle is pi-a_a. Hence the total face weight is

    sum_f w_f = pi(2N+1) - (a_1+a_2+a_3) = 2 pi N,

because a triangulated disk with N interior vertices and three boundary
vertices has 2N+1 interior faces.

Differentiating with respect to u=log r gives a weighted graph Laplacian:
`DK` has off-diagonal entry `-w_ij` for adjacent disk vertices and diagonal
entry the sum of incident weights. A three-disk face contributes

    w_ij = sqrt(r_i r_j r_k/(r_i+r_j+r_k)) / (r_i+r_j),

and a two-disk wall face contributes

    w_ij = sqrt(r_i r_j)/(r_i+r_j).

All weights are positive. Each is at most 1/2; each disk edge borders two
interior faces, so its total weight is at most 1. The disk-vertex graph is
connected: the bounded-face dual is connected, every bounded face contains
a disk vertex, and adjacent bounded faces share an internal edge containing
a disk vertex (the only wall-wall edges are on the outer face). Disks in a
single face are pairwise adjacent. Thus DK is positive definite on the
hyperplane sum u_i=0. The vector K has coordinate sum zero, so it is
the gradient of a strictly convex potential on that hyperplane.

Here is the needed coercivity argument. For a nonempty proper subset S of disk
vertices, let W(S) be the sum of weights w_f over interior faces whose disk
vertices all lie in S. The induced embedded graph on S and the three walls
has at most 3|S|+3 edges. Complete it to a triangulation with outer face
w_1w_2w_3.
It has 2|S|+1 bounded faces. Original faces with all their disk vertices in
S remain, and at least one bounded face is new because a disk was omitted.
If a retained face is a corner face at V_a with angle a_a, its weight is pi-a_a, so it
contributes a strict deficit a_a relative to pi. If no corner face is retained,
the three faces incident to the outer wall edges are all new, giving at least
three missing faces. Consequently

    2 pi |S| - W(S) >= delta,    delta = min(a_1,a_2,a_3) > 0.   (2)

For sum u_i=0, decompose the limiting directional derivative into upper level
sets S_s={i:u_i>=s}. In a face, as t tends to infinity, its angle mass
concentrates on the entries with minimum u_i. Therefore

    lim_{t->infinity} K(tu) dot u
      = integral_{min u}^{max u} (2 pi |S_s|-W(S_s)) ds
      >= delta (max u-min u).

To make the bound uniform along the ray, write m_f=min_{i in f} u_i. At
scale t, an angle at a disk with u_i>m_f is at most
`pi exp(-t(u_i-m_f)/2)`, by the displayed face formulas. Each noncorner face
has at most two such vertices; integrating
`(u_i-m_f) theta_i(tu)` from 0 to 1 costs at most 2pi per such vertex.
There are 2N-2 noncorner faces. If Phi is the potential with gradient K,

    Phi(u)-Phi(0) >= delta (max u-min u) - 4 pi (2N-2).

Thus Phi is coercive on sum u_i=0. It has a minimizer, and strict convexity
makes that minimizer unique.

The Hessian also obeys `0 <= DK <= N I - 11^T`: each pairwise edge weight is
at most 1, and the complete-graph Laplacian is `N I - 11^T`. The descent
lemma then gives

    Phi(u-K(u)/N) <= Phi(u) - ||K(u)||^2/(2N).

Coercivity bounds the iterates, and every limit point is the unique minimizer;
so the stated iteration converges. An explicit, though weak, error certificate
is also available. Write `delta=min(a_1,a_2,a_3)` and
`D=4 pi (2N-2)/delta`. The displayed coercivity estimate puts the minimizer
inside `osc(u)<=D`; along the descent iterates, `Phi` never exceeds `Phi(0)`,
so the same bound holds. On this region each triangle-face edge weight is
at least `exp(-D)/(2 sqrt(3))`, and each wall-face edge weight is at least
`exp(-2D)/2`. For a connected graph on N vertices the weighted Laplacian
therefore has eigenvalue at least `exp(-D)/(2 sqrt(3) N^2)` on the zero-mean
subspace (use a spanning tree and Cauchy-Schwarz along paths). Combined with
the upper eigenvalue bound N, this gives a uniform linear contraction factor
`1-exp(-D)/(2 sqrt(3) N^3)` for the error in one iteration. The certificate
can be extremely slow when the triangle has a very small angle. N=1 is the
zero-dimensional normalized case and gives the incircle.

## From angle equations to actual disks

Build one Euclidean polygon for each face:

* For three disks, use the triangle of centers with side lengths r_i+r_j.
* For two disks and a wall, use the convex quadrilateral formed by the two
  centers and their perpendicular feet on the wall. The feet are separated
  by `2 sqrt(r_i r_j)`.
* For a corner face at V_a with angle a_a, use the quadrilateral of the corner, the
  circle center, and its two wall feet. Each corner-to-foot wall segment has
  length `r_i cot(a_a/2)`.

Glue matching center edges and center-to-foot edges according to G. The
result is a topological disk. The K equations say its total angle at each
circle center is 2pi. At a wall foot the two right angles sum to pi; at the
three corners the angles are a_1,a_2,a_3. It is therefore a flat disk with a
developing map into the plane. Its boundary is three positive straight runs
with turns pi-a_1, pi-a_2, pi-a_3, hence is a simple triangle similar to the input triangle.
The developing map is a local homeomorphism, including at seams and boundary
vertices. Its boundary has winding number one around the triangle interior.
Degree (or the winding-number sum of the oriented face polygons) proves the
map covers that triangle exactly once. In particular no face overlap occurs.

In each face, the sector of a disk is contained in the face: the opposite
center edge is covered by the two other tangent disks' radius segments, or
the opposite wall segment is a supporting tangent. The face sectors around a
disk have total angle 2pi. They therefore fill that disk, and different disks
have disjoint interiors. This recovers an actual packing, not just formal
angle data.

Along V_1V_2, the corner-to-foot lengths are `r_i cot(a_1/2)` and
`r_j cot(a_2/2)`, while consecutive tangent disks contribute the foot gap
`2 sqrt(r_i r_j)`. Their sum is L_G. Scaling all radii and centers by c/L_G
puts the developed boundary on the given side length c and scales
`sum r_i^2` by `(c/L_G)^2`.

Finally, `CONTACT_THEOREM.md` proves that every global maximum has 3N
contacts. Its contact graph plus the three wall edges is a triangulation with
outer face w_1w_2w_3, so it appears in G_N. Conversely every graph candidate above
is feasible. Comparing their finitely many areas gives (1).

## Limits and formalization status

The angle-root theorem and the development/embedding argument are proved in
this note, not in Lean. `FixedN.lean` formalizes polynomial disk feasibility
and the compact-box extremum step; it does not formalize the triangulation,
angle, potential, or developing-map arguments. Formula (1) is exact but can
require enumerating a very large set of triangulations. The greedy largest
empty-circle conjecture is not proved by this reduction; it would require
showing which graph wins the maximum for every angle triple and N.

The result is presented as a derivation in this project, without a claim of
novelty. Ninjbat's 2016 paper states the arbitrary-N largest-empty-circle
greedy question as the Melissen conjecture ([DOI](https://doi.org/10.1007/s40598-016-0047-5)).
Chiang, Hoffmann, and Rosen published *A generalized Malfatti problem* in
2012 ([DOI](https://doi.org/10.1016/j.comgeo.2010.06.005)); its primary text
was not accessible during this research round, so its exact scope remains
unchecked. A 2024 paper by Chiang and Chiang cites that work and describes
extended Malfatti arrangements with prescribed tangency patterns, while its
own algorithmic objective also includes keeping radii in a narrow range
([paper](https://doi.org/10.3390/math12172733),
[registered abstract](https://api.crossref.org/works/10.3390/math12172733)).
These are related circle-packing problems, but the available evidence does
not settle whether this arbitrary-N finite formula is known. A systematic
literature review is needed before any priority claim.
