> This research manuscript is part of the computer-assisted work. The Lean proof through ten discs has its own [contact reduction](REPORT.md).

# Maximum total disk area in a fixed triangle

Fix a closed nondegenerate Euclidean triangle T and an integer N at least one.
Centers and radii are all free. Maximize $S=\sum_i r_i^2$; actual area is
$\pi S$. A contact is either an external tangency of two disks or a disk
tangent to a side. In all contact counts below the three corners of T are
**not** counted as contacts.

**Finite-candidate theorem.** Every global maximum has positive radii and
exactly $3N$ contacts. Its $3N$ by $3N$ contact differential is nonsingular,
and its unique KKT multipliers are strictly positive. Thus every maximum is
represented by a simple triangulation with the three walls as its designated
outer face. The maximum value is found by enumerating finitely many isolated
nonsingular algebraic candidates.

The proof first chooses a contact-minimal global maximum and proves its
contact matrix nonsingular. Euler's planar bound then forces exactly $3N$
contacts. Any other global maximum has at least that many contacts by
minimality and at most that many by planarity, hence also has $3N$ and the
same nonsingularity argument applies. No incircle or greedy insertion order
is assumed.

## 1. Compactness and planarity

Allow zero radii temporarily. The centers lie in T and all radii are
bounded by its diameter. With inward unit normals $n_s$ and affine signed
distances $d_s(c)=n_s\cdot c+b_s$, use

$$
r_i\ge0,\qquad h_{is}=d_s(c_i)-r_i\ge0,\qquad
h_{ij}=\|c_i-c_j\|-r_i-r_j\ge0.
$$

This nonempty feasible set is compact. No positive disk in T contains a
vertex of T, since the distance from any interior center to either
incident supporting line is at most its distance to the vertex, with at
least one strict inequality. A finite union of positive closed disks
therefore misses an open region inside T near that vertex. A zero radius
can be replaced by a sufficiently small positive disk there, avoiding all
the other zero centers too. This excludes zero radii at global maxima.

For any positive packing draw disk contacts by center segments and side
contacts by perpendicular segments to the sides. All lie inside the disks
except at contacts and cannot cross. Contact points on each disk are
distinct: two different disks tangent to it at the same point on the same
ray would overlap, and an external disk on a wall contact ray would leave
T. Feet lie strictly inside the sides. Attach one vertex to each side
outside T and join it to all its feet by a fan. The three fans are disjoint:
they can lie in disjoint thin exterior triangles with bases the sides.
The three exterior vertices can be joined in order around the outside of
the fans, via the respective corners, enclosing the drawing. Suppress the
feet as vertices. This is a simple plane graph on $N+3$ vertices with
$m+3$ edges, where m is the number of contacts. Euler's bound gives

$$
m+3\ \le\ 3(N+3)-6,\quad\text{so}\quad m\le 3N.
$$

Equality gives a connected triangulation with the outer wall triangle.

## 2. A maximizer with a full-rank contact system

Among the global maxima, choose one P with the fewest contacts. This minimum
exists because the contact count is an integer between 0 and 3N. Its radii
are positive by the preceding argument. Write x=(c_1,...,c_N,r_1,...,r_N).
For every active contact use the slack functions

$$
h_{ij}(x)=|c_i-c_j|-r_i-r_j,\qquad
h_{is}(x)=d_s(c_i)-r_i.
$$

They are convex and differentiable near P. Their gradients form an
m-by-3N matrix A, where m is the contact count. All inactive slacks
are strictly positive.

Suppose Au=0. For small positive and negative t, convexity implies
h_alpha(P+tu)>=h_alpha(P)+t Dh_alpha(P)u=0 for each active slack;
inactive constraints remain slack. So both signs are feasible. Since
S(P+tu)=S(P)+2t sum_i r_i u_{r_i}+t^2 sum_i u_{r_i}^2 and P is a maximum,
both coefficients must vanish. In particular every radius component of u
is zero.

For a disk contact ij, set v=u_{c_i}-u_{c_j}. The zero derivative says
(c_i-c_j) dot v=0. Along the line P+tu,

$$
|c_i-c_j+tv|^2=|c_i-c_j|^2+t^2|v|^2.
$$

If v is nonzero, that contact opens strictly for every sufficiently small
t nonzero. Wall contacts stay exact because their slacks are affine and
their derivatives vanish. All the resulting packings have the same
radii, so they are still global maxima and have fewer contacts. This
contradicts the choice of P. Hence the center velocities are equal along
every disk-contact edge.

They are therefore constant on each connected component of the disk
contact graph. A component with nonzero common velocity u can be tangent
to at most one side: a wall contact forces its inward normal to be
perpendicular to u, and no two sides of a nondegenerate triangle are
parallel. Homothetically expand that component, including all its radii, by
a factor 1+epsilon about any point on its contacted side. If it contacts no
side, use any center of homothety. Internal disk tangencies are preserved. Any other
disk or wall constraint involving the component was slack and remains
feasible for sufficiently small positive epsilon. But S strictly
increases, contradicting global maximality. Thus ker A={0}.

Since m<=3N by planarity, full row rank and trivial kernel imply
m=3N and A is square and nonsingular.

The constraint qualification for KKT holds because A is invertible:
choose u with Au=(1,...,1), so every active slack initially increases.
Thus there is a unique multiplier vector lambda with lambda_alpha>=0 and

$$
\nabla S + A^\mathsf{T}\lambda=0.
$$

In particular the equations for disk i are

$$
\sum_{j:\,ij\ {\rm contact}}\lambda_{ij}
  \frac{c_i-c_j}{|c_i-c_j|}
+\sum_{s:\,is\ {\rm contact}}\lambda_{is}n_s=0,\qquad
\sum_j\lambda_{ij}+\sum_s\lambda_{is}=2r_i.
$$

These are the local force-balance and radius-balance conditions. To see every
multiplier is strictly positive, fix an active contact $\alpha$ and choose
$u=A^{-1}e_\alpha$. For small $t>0$, convexity makes all active slacks
feasible, while $\alpha$ opens and inactive slacks stay positive. If
$\lambda_\alpha=0$, the objective has no linear change along this direction;
its quadratic change is nonnegative. A positive quadratic change contradicts
maximality, and zero change gives another maximum with fewer contacts. Both
are impossible. Hence every $\lambda_\alpha>0$.

## 3. Finite exact enumeration

With each of the three side walls represented by one outer vertex, every
contact-minimal global maximum gives a simple triangulation on N disk
vertices and the three outer vertices. There are finitely many such
labelled triangulations. For one graph, the 3N active equations are

$$
d_s(c_i)-r_i=0,\qquad
||c_i-c_j||^2-(r_i+r_j)^2=0.
$$

The squared disk equation has gradient equal to 2(r_i+r_j) times the
unsquared contact gradient. The scale is positive, so the full Jacobian
remains nonsingular. These are polynomial equations of degree one at wall
edges and degree two at disk edges. Every desired solution of this graph
is therefore an isolated nonsingular root. A fixed graph has at most
2^q such complex roots, where q is its number of disk-disk edges, by
the affine Bézout bound; wall edges contribute degree one. The coefficients
are in the field generated by the fixed triangle's coordinates and side
lengths. If the input triangle has algebraic coordinates, standard exact
real-algebraic root isolation applies. Reject roots that fail
the positive-radius, side-orientation, and all-pairs disjointness
inequalities. Every global maximum value is represented among the
remaining roots because the contact-minimal global maximum is one of them.

The complementary [angle-deficit construction](ANGLE_DEFICIT.md) gives a
unique radius ratio and a drawing procedure for each such triangulation, and
expresses the maximum as a finite maximum over these graphs. This gives an
effective finite reduction. A numerical search alone cannot certify
global optimality. A global proof for a specific N still needs exhaustive
contact-graph enumeration and exact root isolation (or rigorous interval
bounds) for the resulting systems.

## Sources

* V. A. Zalgaller and G. A. Los, “The solution of Malfatti's problem,”
  Journal of Mathematical Sciences 72 (1994), 3163–3177,
  [DOI 10.1007/BF01249514](https://doi.org/10.1007/BF01249514). This is
  the three-circle Malfatti problem, not a result for arbitrary N.
* R. Enkhbat and M. Barkova, “Global search method for solving Malfatti's
  four-circle problem,” Proceedings of Irkutsk State University,
  Mathematics 15 (2016), 38–49. [Full text](https://cyberleninka.ru/article/n/global-search-method-for-solving-malfatti-s-four-circle-problem),
  [DOAJ record](https://doaj.org/article/8101c92712dd4f93b815924ab2af2c37).
  Its abstract states that extending the greedy method beyond four circles
  remains a conjecture; it studies a numerical example, not a theorem for
  arbitrary input triangles or arbitrary N.
* C.-S. Chiang and Y.-T. Chiang, “The Various Radii Circle Packing Problem
  in a Triangle,” Mathematics 12 (2024), 2733,
  [DOI 10.3390/math12172733](https://doi.org/10.3390/math12172733).
  This discusses algorithmic triangle packings with the aim of keeping
  the radii within a small range. It is adjacent background, not the
  unconstrained maximum-total-area theorem proved here.
