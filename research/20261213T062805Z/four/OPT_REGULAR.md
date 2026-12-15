# 任意极值布局的逐项半径、边际收益及极限剩余集

依赖 [条带反向准乘法](../search/REVERSE.md)、[临界测度](../search/CONTENT.md) 和 [最优条带](OPT_STRIP.md)。记 $\delta$ 为上述两侧估计的指数。由 [邻环加强下界](../shear/EXPONENT.md) 及 [贪心斜率](../slope/SLOPE.md)，$13/10\le\delta\le1.35$。本稿讨论真实极值者，未预设贪心的最优性。

## 1. 结论

容器 $\Omega$ 为固定有界连通的非圆盘开集，边界由有限条线段和圆弧组成。特别适用于任一非退化三角形、正方形、三相切有界空隙 L 或双墙顶角空隙 W。以下比较常数允许依赖 $\Omega$，不依赖布局、圆数及阈值。空白面积均除以 $\pi$，最大允许半径记为 $r_0$。

**定理一。** 记 $U_N^*$ 为用 $N$ 圆的最小空白。在任意一个 $N$ 圆全局最优布局内，按半径非增排列，$d_N$ 为在该布局外还能放入的最大新圆半径，则
$$
 \boxed{\quad r_i\asymp_\Omega i^{-1/\delta}\quad(1\le i\le N),
  \qquad d_N\asymp_\Omega N^{-1/\delta},\qquad
  U_N^*-U_{N+1}^*\asymp_\Omega N^{-2/\delta}.\quad}              \tag{1}
$$
尤其半径估计对所有有限最优者的每个编号一致。极小值存在，因为圆心在 $\overline\Omega$，半径受圆心至补集的距离限制，允许零半径后紧。任何有限族仍能加入一个正盘，否则开集需要被有限个内部不交的闭圆盘覆盖。这种并集的内部恰是各开盘的并，因圆周上至多两个盘相切，在每个切点附近都有开缺口。连通非圆盘的开集不可能等于相应单个开盘。

**定理二。** 取任意一列极值布局 $P_n$，有以下两种选择。

- 固定圆数最优，$N=N_n\to\infty$，定义尺度 $t_n=N_n^{-1/\delta}$。
- 正部阈值收益最优，给定 $t_n\downarrow0$，仅留半径严格大于 $t_n$ 的盘。

将每个布局按半径排序，允许任意并列顺序并用零半径补齐。逐编号取任意收敛子列，丢弃极限中的零半径，所得 $P$ 是全测度填充。前 $N$ 枚的空白与 $N^{1-2/\delta}$ 同阶，且 $r_i\asymp i^{-1/\delta}$。记闭剩余集
$$
                  K=\overline\Omega\setminus\bigcup_{D\in P}D^\circ.
$$
对所有 $x\in\mathbb R^2$ 及 $0<v\le R\le\operatorname{diam}\Omega$，用 $N_v(S)$ 记半径 $v$ 的盘覆盖 $S$ 所需的最少个数，则
$$
                     N_v(K\cap B(x,R))\le C_\Omega(R/v)^\delta. \tag{2}
$$
因此 $K$ 的 Assouad 维数、上下盒维数和 Hausdorff 维数均为 $\delta$，且
$$
                    0<\mathcal H^\delta(K)<\infty .
$$
由 [任意填充的内容下界](../search/CONTENT.md)，这是这些维数在该容器中可达到的最小值。

**定理三。** 对给定布局及尺度 $t$，令 $\mu_t$ 在空白处密度为 $1/\pi$，在每个半径 $r$ 的盘上均匀分配其成本 $\min(r^2,t^2)$。在定理二的任意收敛子列内取归一测度 $\nu_n=t_n^{\delta-2}\mu_{t_n}$ 的任一弱极限 $\nu$。则
$$
              c_\Omega\,\mathcal H^\delta|_K\le \nu
                  \le C_\Omega\,\mathcal H^\delta|_K,\qquad
              \nu(B(x,R))\le C_\Omega R^\delta .               \tag{3}
$$
即在任意 Borel 子集上都可比较。这里不主张每个球都有同阶正下界，例如相切尖角附近可能更小。

## 2. 整体计数

对尺度 $t$ 写 $G_t(P)=\mu_t(\overline\Omega)$。由 [反向准乘](../search/REVERSE.md)、[内容稿](../search/CONTENT.md) 的容器比较，
$$
 M_t(s)\asymp t^{2-\delta}s^\delta\ (s\ge t),\qquad
 C_t^*(\Omega)\asymp_\Omega t^{2-\delta},\qquad
 U_N^*(\Omega)\asymp_\Omega N^{1-2/\delta}.                    \tag{4}
$$
其中 $M_t$ 是条带成本，$C_t^*$ 是最小阈值成本。对更一般的有限弧边界容器，内容稿第 1 节给下界，上界由 [最优条带稿](OPT_STRIP.md) 式 (8) 或按方格填充给出，阈值到圆数的转化不变。以下只需 $0<t\le r_0$，有限个小圆数可调整常数。定理二两类布局均满足
$$
                    c_\Omega t^{2-\delta}\le G_t(P_n)
                                           \le C_\Omega t^{2-\delta}.
                                                                    \tag{5}
$$
圆数最优时上界用 $U_N^*+Nt^2$，下界用 $C_t^*$。

将 $\Omega$ 外的固定大方块内补集也填回，方块足够大以包含任意原盘的同心四倍盘。因边界条数和长度有界，额外成本至多 $C_\Omega t^{2-\delta}$，用最优条带稿 (8)。方块之外作空白。按 [反向准乘](../search/REVERSE.md) 引理 2，对每一枚半径 $r>t$ 的原盘，四倍盘内的成本至少为 $c M_t(r)$。在同一半径层 $(u,2u]$，四倍盘重数有统一上界。用 (4)、(5) 得到
$$
        \#\{i:r_i>u\}\le C_\Omega u^{-\delta},\qquad u\ge t,  \tag{6}
$$
这里对从 $u$ 开始递增的二进层求和。圆数最优时，$u<t$ 由 $N=t^{-\delta}$ 直接成立。阈值最优时仅留了 $r_i>t$，同样成立。因此在两类布局内均有 $r_i\le C_\Omega i^{-1/\delta}$。

## 3. 有限 $N$ 的反向估计

固定圆数最优时，(6) 给出 $\sum_{i\le N}r_i\le C_\Omega N^{1-1/\delta}$。任意空白点在距容器边界 $d_N$ 内，或在距某个盘的外侧 $d_N$ 内，否则可放更大圆。因此
$$
 c_\Omega N^{1-2/\delta}\le U_N^*
       \le C_\Omega\left(d_N+d_N\sum_{i\le N}r_i+Nd_N^2\right).
$$
右端逐个计算外环带面积，加上可求长边界的邻域估计。代入 $d_N=zN^{-1/\delta}$，得 $z\ge c_\Omega>0$。又 $d_N\le r_N$，否则直接以待加盘替换最小圆改进。由此
$$
  c_\Omega N^{-1/\delta}\le d_N\le r_N\le C_\Omega N^{-1/\delta}.
$$
在 $N$ 圆最优者上加盘，或在 $N+1$ 圆最优者上删最小盘，给
$$
  d_N^2\le U_N^*-U_{N+1}^*\le r_{N+1}(P_{N+1})^2 .
$$
这已证 (1) 的后两项。

任取固定 $0<\gamma<1$ 足够小。若 $1\le i\le\gamma N$，则
$$
  c_\Omega i^{1-2/\delta}
     \le U_{i-1}^*-U_N^*\le\sum_{j=i}^N r_j^2
     \le C_\Omega r_i^{2-\delta}.
$$
首式由 (4)，令 $\gamma$ 小使较小的 $U_N^*$ 被吸收，$i=1$ 用 $U_0^*=|\Omega|/\pi$。末式用 (6) 按 $r_i$ 向下倍频分层及 $\delta<2$。故 $r_i\ge c_\Omega i^{-1/\delta}$。若 $i>\gamma N$，用 $r_N$ 的下界即可。定理一得证。

## 4. 有限极值者的局部成本

两类布局对一切球都有
$$
                  \mu_t(B(x,R))\le C_\Omega t^{2-\delta}R^\delta.
                                                               \tag{7}
$$
当 $R<t$，用密度不超过 $1/\pi$ 即可。$R$ 大于某固定小常数时用 (5)。以下假定 $t\le R$ 且 $R$ 小。

先构造一种局部替换，记 $B=B(x,R)$。所有半径至少 $R$ 且与 $B$ 相交的盘均保留，只有有界多枚，因为每枚都含半径 $R/2$ 的子盘在 $3B$ 内。将 $B\cap\Omega$ 内扣掉这些大盘后的部分重新填回。边界由有界条数的圆弧和线段组成，长度 $O_\Omega(R)$，故可用至多 $C_\Omega M_t(R)$ 的成本填回，见最优条带稿 (8)。其余所有与 $B$ 内部相交的盘都移除，但横越 $\partial B$ 的小盘在外侧的月牙仍填回。由 [反向准乘](../search/REVERSE.md) 式 (4)，这些月牙的总填回成本也是 $O(M_t(R))$。因原盘不重叠，所有外侧碎片之间及它们与保留盘之间均无干涉。其余未碰到 $B$ 的盘保持不动。

只保留新填入者中半径大于 $t$ 的盘，数量为 $k$。新布局 $P'$ 有
$$
 \begin{split}
    k t^2&\le C_\Omega M_t(R),\\
    G_t(P')&\le G_t(P)-\mu_t(B)+C_\Omega M_t(R).
 \end{split}                                                   \tag{8}
$$
第二式把原来留在 $B$ 内的大盘成本重新加回，最多 $O(t^2)$。外侧移除碎片的原成本非负，可直接忽略。由阈值最优性即得此类布局所需的 (7)。

对固定 $N$ 的极值布局，(8) 给 $k\le C_\Omega N R^\delta$。故所用 $R$ 小常数可取到使 $k\le N/2$。令被删的原盘数量为 $m$。直接按真实空白计，所有新填回处的空白成本不超过其阈值成本，所以
$$
 U(P')\le U_N^*+C_\Omega M_t(R),\qquad
 U(P')\ge U_{N-m+k}^* .
$$
由 (1) 的边际收益下界，若 $m>k$，则 $c_\Omega(m-k)t^2\le C_\Omega M_t(R)$，因为所经过的编号均不超过 $N$，$U_0^*-U_1^*$ 则单独为正常数。故不论 $m,k$ 次序如何均有 $m t^2\le C_\Omega M_t(R)$。若 $m<k$，由 (1) 的上界还有 $U_N^*-U(P')\le C_\Omega k t^2$。两种情形合起来，
$$
 G_t(P)-G_t(P')\le U_N^*-U(P')+m t^2\le C_\Omega M_t(R).
$$
因为未动盘贡献相消，被删盘每枚成本至多 $t^2$，新盘成本非负。代回 (8)，用 (4) 即得 (7)。此证明允许固定圆数布局中的个别旧盘半径小于 $t$。

## 5. 极限填充和局部覆盖

**局部计数。** 任取 $x\in\mathbb R^2$，$t\le u\le R$。半径在 $(u,2u]$ 且与 $B(x,2R)$ 相交的盘的四倍盘均在 $B(x,12R)$ 中。在此球内的 $\Omega$ 外部分以成本 $O_\Omega(M_t(R))$ 填回，边界长度及条数仍受控。全平面上域内原布局及这一填回合在一起应用反向准乘稿引理 2。由 (7) 及四倍盘重数，
$$
    \#\{i:u<r_i\le2u,\ D_i\cap B(x,2R)\ne\varnothing\}
                \le C_\Omega(R/u)^\delta.                    \tag{9}
$$
当球在域内，不需要任何外部填回。此时更明确有
$$
    \#\{i:u<r_i\le2u,\ D_i\cap B(x,2R)\ne\varnothing\}
     \le C u^{-\delta}t^{\delta-2}\mu_t(B(x,12R)).
                                                               \tag{10}
$$

逐编号收敛子列由参数紧性和对角线法取得，极限的正盘仍可行。由 (6) 得各序号平方半径受同一可和序列 $C_\Omega i^{-2/\delta}$ 控制。由 (5) 原空白趋零，故极限填满至全测度。极限盘族也有 (6)，平方尾部至多 $C_\Omega N^{1-2/\delta}$，下界用 (4)。反向计数由这一下界及第 3 节分层求和得到 $r_i\ge c_\Omega i^{-1/\delta}$。因此极限确为一个无限序列。

取任一子列使 $\nu_n$ 弱收敛到 $\nu$，这是可行的，因为 (5) 给统一有限质量且支集在同一紧集。总质量有正下界。(7) 传到开球有 $\nu(B(x,R))\le C_\Omega R^\delta$。每枚极限开盘的任一紧含小球在原布局里最终都被同一枚正半径盘覆盖，故其归一成本至多 $t_n^\delta\to0$，于是 $\nu$ 支承于 $K$。

对极限盘族，(9) 对任意 $0<u\le R$ 成立。若 $\overline B(x,20R)\subset\Omega$，还有
$$
 \#\{i:u<r_i\le2u,\ D_i\cap B(x,2R)\ne\varnothing\}
     \le C u^{-\delta}\nu(\overline B(x,20R)).                 \tag{11}
$$
确实，对给定 $u,R$ 只涉及有限枚极限盘，原布局对应盘最终有半径在 $(u/2,3u]$，且碰到 $B(x,3R)$，其四倍盘在 $B(x,18R)$ 内。用同一计数和重叠界，内球情形再取闭球质量的上极限，不大于极限测度在该闭球的质量。此步没有假设球的边界具有零质量。

设 $0<v\le R$，估计 $K\cap B(x,R)$ 的 $v$ 邻域面积。该邻域在 $B(x,2R)$ 内。域外部分面积 $O_\Omega(Rv)$，因为只需考虑 $\partial\Omega$ 在 $B(x,3R)$ 内的有限条弧及线段，长 $O_\Omega(R)$。域内只需估计各盘圆周厚 $v$ 的内环与 $B(x,2R)$ 的交，因为极限空白为零测。相交的半径 $>R$ 的盘只有 $O(1)$ 枚，每一枚相应面积为 $O(Rv)$，同样用在 $B(x,3R)$ 内的弧长。对其余半径 $r_i\le R$，按层 $u<r_i\le2u$，每盘贡献至多 $C\min(u^2,uv)$。由 (9)，这些盘合计至多
$$
 C_\Omega R^\delta\sum_{u=R2^{-j},\ j\ge1}
                          u^{-\delta}\min(u^2,uv)
       \le C'_\Omega R^\delta v^{2-\delta}.                   \tag{12}
$$
最后一步分别在 $u\le v$ 和 $u>v$ 用 $\delta<2$ 与 $\delta>1$。此量也吸收 $O_\Omega(Rv)$。取边长 $v/2$ 的正方格，接触集合的每格都在上述邻域内且可被一枚半径 $v$ 的盘覆盖。这证明 (2)。特别地 $K$ 的 $\delta$ 维 Hausdorff 测度有限。另一方面 (7) 的极限和 $\nu$ 支承于 $K$ 直接给出 $\nu\le C_\Omega\mathcal H^\delta|_K$，因为任意小集合都可用半径至多其直径的球包住，单点无质量。故 $\mathcal H^\delta(K)>0$，结合 (2) 即得各维数相等及定理二。

## 6. 极限质量与临界测度的反向比较

若 $\overline B(x,20R)\subset\Omega$，改用 (11) 代替 (9)，上节的邻域估计加强为
$$
     C Rv+C v^{2-\delta}\nu(\overline B(x,20R)).
$$
仍以边长 $v/2$ 的格覆盖，乘格径的 $\delta$ 次方后，首项为 $O(Rv^{\delta-1})$，令 $v\downarrow0$ 消失。于是
$$
   \mathcal H^\delta(K\cap B(x,R))
                    \le C \nu(\overline B(x,20R)).
$$
任取紧集 $E\subset K\cap\Omega$，用边长 $R/2$ 的方格覆盖 $E$。每个相交格选一个 $x\in E$，用 $B(x,R)$ 罩该格。当 $R$ 足够小，对全部选点都有 $\overline B(x,20R)\subset\Omega$，且这些扩大球重数有绝对上界。故 $\mathcal H^\delta(E)$ 至多为 $E$ 的闭 $20R$ 邻域的 $\nu$ 质量乘统一常数。令 $R\downarrow0$ 并用有限测度的上连续性，得 $\mathcal H^\delta(E)\le C\nu(E)$。$\mathcal H^\delta|_K$ 是紧集上的有限 Borel 测度，故由内正则性推广到全部内部 Borel 子集。$\partial\Omega$ 为有限条可求长弧，$\delta>1$，其临界测度为零。定理三得证。

**尚未给出的信息。** (1) 是统一常数下的量级，不能推出逐个边际收益单调或等于对应贪心圆的平方。定理二、三不判定不同子列极限是否相同，也不判定精确的 $\delta$。
