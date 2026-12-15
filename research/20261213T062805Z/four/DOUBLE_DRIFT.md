# 双侧闭合的纵向位移及反演成本

沿用 [双切链变形](DOUBLE_CUT.md) 记号。与单侧不同，左、右墙的邻圆半径都可能下降。若估计墙链上每一段纵距的导数再相加，靠近狭缝的变化可能为 $O(1/h)$，过大。这里改用截断平方高度在电导网上的离散 Green 恒等式。

## 1. 高层电势、共轭量与二次矩

[条带衰减稿](STRIP_DECAY.md) 第 2、3 节的推导逐字适用于两侧都有切链的情形。在 $1<y<H$ 展开面仍正向且覆盖数为一，两路及 $X$ 是下部端点，$Y$ 保持电势 0 及净电流 0。[双切链稿](DOUBLE_CUT.md) 末式给初始能量上界 $Ch^{-3}$，故
$$
 |\phi_i|\le Ch^{-3/2}e^{-\gamma y_i},\qquad
 |\Omega_{ij}|\le Ch^{-3/2}e^{-\gamma\min(y_i,y_j)}               \tag{1}
$$
在纵坐标至少 40 的高处成立。$\Omega_{ij}$ 是圆心连线的角速度。以下 $C,\gamma>0$ 表示绝对常数或只依赖初始固定界 $C_0$ 的常数。

记
$$
 J_i=r_i\sum_{f\ni i}h_f,\qquad
 W_i=\sum_{l\sim i} w_{il}(y_l-y_i)^2.
$$
对每个内点以及 $Y$，有
$$
                              J_i\le C W_i.                     \tag{2}
$$
事实上，取一个邻面 $f$，在 $i$ 的完整角为 $\alpha$，$u=h_f/r_i=\tan(\alpha/2)$。两条射线方向角为 $\theta,\theta+\alpha$。若邻点 $l$ 为有限圆，则 $d_{il}\ge r_i+h_f^2/r_i$，墙方向水平且不贡献。故本面在 $W_i$ 中的份额至少为
$$
 h_f r_i(1+u^2)(\sin^2\theta+\sin^2(\theta+\alpha))
 \ge 2h_f r_i\min(1,u^2),
$$
由 $\sin^2\theta+\sin^2(\theta+\alpha)\ge1-|\cos\alpha|$。这已控制 $\alpha\ge\pi/8$ 的部分。其余角的 $h_f$ 总和至多 $2\pi r_i$。只要有一角至少 $\pi/8$，就有 $W_i\ge c r_i^2$。若所有角更小，由内点整周或 $Y$ 的下半周中距竖直方向小于 $\pi/8$ 的扇区，所及各角两边的正弦绝对值均至少 $1/\sqrt2$，且各 $h_f$ 之和至少 $r_i\pi/8$，仍有该下界。证得 (2)。

令 $v_i=1-\phi_i\ge0$。固定 $L\ge40$，在 $0\le y\le L+4$ 取 $F(y)=y^2$，之后按切线继续，故为凸的 $C^1$ 函数。则
$$
 \begin{split}
 \sum_{y_i\le L} v_i W_i
 &\le\sum_i v_i\sum_{l\sim i}w_{il}
 [F(y_l)-F(y_i)-F'(y_i)(y_l-y_i)]\\
 &=-\sum_i F(y_i)\mathcal L v_i
      +\sum_i v_i F'(y_i)\mathcal L y_i .
 \end{split}                                                     \tag{3}
$$
首行因边长至多 2.2，低处各项恰好为平方差，高处非负。两项中只需考察端点。$X$ 处 $y_X=v_X=0$，$Y$ 处 $\mathcal L v_Y=0$ 且 $\mathcal L y_Y=2$，总贡献 $O(L)$。切链处 $F(y_i)=O(h^2), F'(y_i)=O(h)$，$v_i\le Ch^{-2}$，而 $\sum |\mathcal L v_i|\le C/h$，$\sum|\mathcal L y_i|\le Ch^2$，贡献 $O(h)$。故 (3) 至多 $CL$。

对切链点本身，其初始保留角和至多 $2\pi$，全程角和增量绝对值至多 $C\epsilon/h$，由双切链稿 (10)。每一面 $h_f\le C\sqrt{r_i}$，小于 $\pi/2$ 的角还满足 $h_f\le r_i\alpha$。于是 $\sum_f h_f\le C\sqrt{r_i}$，求和得
$$
 \sum_{i\in U_L\cup U_R}J_i=O(h^3),\qquad
 \sum_{i\in U_L\cup U_R}|\phi_i|J_i=O(h).
$$

令 $L=40+(3/\gamma)|\log h|$。在 $j\le y_i<j+1,\ j\ge L-1$ 的任一高层，$J_i$ 总和有统一上界。每面 $h_f\sum_i r_i$ 恰是其圆心三角形或墙面梯形面积，在高处不重叠且面直径小于 4。故由 (1) 求和，高层 $|\phi_i|J_i$ 之和有界。低处在内点用 (2)、(3) 和 $(-\phi_i)_+\le v_i$，$X$ 处 $\phi_X>0$。综上
$$
                   \sum_i J_i\phi_i\ge -C(1+|\log h|).           \tag{4}
$$

## 2. 用面积微分抵消下端运动

记展开的所有有限面面积之和为 $S$，从左墙足沿左切链中心到 $X$ 中心再至右切链中心和右墙足的有向折线为 $\Gamma$，记 $B=\int_\Gamma y\,dx$。即使切链折返，内部有向边相消，仍有
$$
                           2H=S+B .
$$
对一个物理面在有限圆处把完整角写作 $\alpha_{if}$。其面积是三相切空隙面积加各扇形面积 $r_i^2\alpha_{if}/2$。对空隙面积按 $\log r_i$ 微分得 $2r_i(h_f-r_i\alpha_{if}/2)$，即 [弧长稿](../search/ARC.md) 第 3 节的半径导数，墙项取零。合并扇形后求和即得
$$
 S'=2\sum_i J_i\phi_i-\tfrac12\sum_i r_i^2\mathcal L\phi_i
    =2\sum_i J_i\phi_i-\tfrac12 r^2(\psi_L'+\psi_R')+O(h^3).
$$
用到 $\mathcal L\phi_X=\psi_L'+\psi_R'$，切链上 $r_i^2=O(h^4)$ 及总绝对电流 $O(1/h)$。

折线中从 $X$ 到两切链首点的两段对 $B$ 的贡献分别为
$$
 \tfrac12(r+r_{U_{j,1}})^2\sin\psi_j\cos\psi_j .
$$
其导数是 $r^2\psi_j'/2+O(h)$，因 $|\psi_j'|\le C/h$、$\psi_j=O(h)$、$r_{U_{j,1}}=O(h^2)$、$|r'_{U_{j,1}}|\le C$。其余切链段含末端至墙的水平段，总长 $O(h^2)$，边向量导数的绝对值总和为 $O(1)$，由共同长度对数导数 $O(h^{-2})$ 与各边角速度 $O(h^{-1})$ 得到。每个切链中心的纵坐标导数至多 $O(1/h)$，纵坐标为 $O(h)$，故其余段总贡献的导数为 $O(h)$。于是两个可能很大的角速度项完全抵消，由 (4) 得
$$
 H'=\sum_i J_i\phi_i+O(h)\ge -C(1+|\log h|).                     \tag{5}
$$

## 3. 远处圆的物理半径导数

取外障碍曲率 $a,b,c\ge0$，至多一个为 0，$a+b+c+2s_0=1,\ s_0=\sqrt{ab+bc+ca}$，两条墙对应 $A,C$，$q=a+c$。令反演极点及倍率为
$$
 P=(2a/q,-d(\beta)-2s_0/q),\qquad \lambda=4/q,
$$
其中 $d=2+O(\epsilon)$，$d$ 为光滑函数且
$$
                       \int_{\beta_0}^0 |d'|\,d\beta\le C\epsilon.    \tag{6}
$$
墙与圆心 $(1,-d)$ 的单位圆反演后即为所需三外障碍。物理半径 $R_i=\lambda r_i/(|p_i-P|^2-r_i^2)$。同 [任意锚对稿](ALL_ANCHORS.md) 第 3 节，
$$
 \frac1{|p_i-P|}\le C\sqrt q,\qquad
 \frac1{|p_i-P|^2-r_i^2}\le Cq .
$$
顶端圆 $Y$ 可直接使用 (5) 和 $p_Y=(1,H)$，得
$$
 \frac{d\log R_Y}{d\beta}
 \le C_2\sqrt q\,(1+|\log h|+|d'|).                              \tag{7}
$$


对每枚初始高度 $y_i^0\ge C_1(1+|\log h|)$ 的圆 $i$，如 [条带衰减稿](STRIP_DECAY.md) 第 4 节，选初始高度 $[y_i^0-12,y_i^0-11]$ 的固定横切单元路径，长度 $O(1)$，使 $i$ 与 $X,U_L,U_R$ 分开。路径各边长度放大至多 $1/r_0$。左端圆沿左墙从切链末点起的纵距缩小至多 $\exp(-C\epsilon/h^2)$ 倍，故路径全程高度至少 $y_i^0/2-O(1)$，将 $K$ 取足够大即可。取 $C_1$ 充分大，在路径上由 (1) 有 $|\phi|+|\Omega|\le C$。沿左墙从该圆至 $Y$ 的各足点距离 $2\sqrt{r_i r_l}$ 的导数绝对值之和也有界。因为每段长度对数导数是相邻两枚 $\phi$ 的均值，足距至多 2.2 且所有足点依次上升，故总和受
$$
 C h^{-3/2}\int_{y_i^0/2-O(1)}^\infty e^{-\gamma z}\,dz\le C
$$
控制。由 (5)，路径左端圆的纵速度至少 $-C(1+|\log h|)$，横速度绝对值有界。路径上速度差受边长乘 $|\Omega|+\max|\phi|$ 控制，故整条路径同样成立。以 $u_j=dp_j/d\beta$ 写
$$
 \frac{d\log R_j}{d\beta}
 =\phi_j-2\frac{(p_j-P)\cdot(u_j-P')-r_j^2\phi_j}
                  {|p_j-P|^2-r_j^2}.                            \tag{8}
$$

这里有一个需特别处理的项。右边单独的 $\phi_j$ 只有指数衰减界，不能由此直接得到 $\sqrt q$ 因子。将它保留为独立项，在一般高处得到
$$
 \frac{d\log R_i}{d\beta}
 \le C_2\sqrt q\,(1+|\log h|+|d'|)
          + C_2 h^{-3/2}e^{-\gamma y_i^0/2}.                      \tag{9}
$$
这是从 (8) 和 (1) 立刻得到的路径估计。补回顶端无限面后用物理半径角和的最大值原理，按原图传递至 $i$，与条带衰减稿第 4 节相同。$Y$ 处 $\phi_Y=0$，故对 $Y$ 单独使用不带指数项的 (7)。

## 4. 总成本的有向控制

在 [任意锚对稿](ALL_ANCHORS.md) 的极值失效者中，考虑这里的保留面集 $\mathcal F$，包含反演后的顶端面。记其原始贪心面成本之和 $B_{\rm old}=\sum_{f\in\mathcal F} H_t(f_{\rm old})$。两墙和闭合后 $X$ 反演围出的目标空隙记作 $D_0$，假设 $X$ 反演后的终点为原域首圆。若 $B_{\rm old}\ge H_t(D_0)$，所需端面下界已经成立。否则由任意锚对稿的主链估计，或 [近首圆稿](NEAR_ANCHOR.md) 式 (3) 的证明，
$$
 B_{\rm old}\le H_t(D_0)\le C q^{-1/2}\mathcal E_t(1).
$$
因此按 (9) 积分，第一项对应的全部面成本增加量为 $O(\epsilon(1+|\log h|)\mathcal E_t(1))$，其中使用 (6)。单列的 $Y$ 顶面同样包括在内。第二项按原高度的整数层求和，由任意锚对稿式 (5) 各组成本至多 $C\mathcal E_t(1)$，从 $C_1(1+|\log h|)$ 以上开始的指数尾和只增加 $O(\epsilon\mathcal E_t(1))$。这里按各面所含最低有限高度分组。

剩余各层每枚物理半径至多乘 $1+O_K(\epsilon)$。证明和切口稿第 4 节相同。$X$ 条带中心及半径只变 $O(\epsilon)$，各切链点横坐标只变 $O(h^2)$，高度下移至多 $O(h^2)$，后者由 $\psi_j'\ge-C$ 及链长上界得出。各条带半径增长至多 $1/r_0$，极点位移 $O(\epsilon)$。因此 $X$ 及切链上的相对估计成立，反演后的相切面仍保持内部角和，在有限圆间用原图最大值原理即可。每枚贪心后代的半径根据单调、齐次性继承倍率，故面成本按平方倍率控制。低位层共 $O(1+|\log h|)$ 层，得到
$$
 \sum_{f\in\mathcal F} H_t(f_{\rm new})
 \le B_{\rm old}
       +O_K(\epsilon(1+|\log\epsilon|)\mathcal E_t(1))             \tag{10}
$$
在 $B_{\rm old}<H_t(D_0)$ 的情形成立。此处固定 $K$，先令 $\epsilon$ 趋零。
