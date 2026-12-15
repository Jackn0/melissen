# 小网格环带上的近二次能量衰减

本稿处理 [MOTION](../four/MOTION.md) 的速度能量。宏观圆之间的接缝可用 [PAIR_GAP](../four/PAIR_GAP.md) 消除。若要在趋于零的内部尺度闭缝，还需要控制运动在远处的代价。这里得到一个网格**不要求相邻半径比或顶点度有界**的环带估计。仍须网格最大直径在所用环带上足够小。极值填充尚无这个保证。

## 1. 定理

用圆心三角面铺成一个有限环形网格，三角形正向，相邻盘外切。允许给定任意保持各边外切的一阶运动，外圈上的圆心与半径不动。记内圈在半径 $R$ 的球内，外圈在半径 $SR$ 的闭球以外，$S>1$。以球心为原点，要求开环带 $R<|z|<SR$ 被实际嵌入的完整网格覆盖一次，外圈包围此球，内圈不必是同心圆。每面内心 $o_f$，内切半径 $h_f$。采用 MOTION 的符号，置
$$
 E_f=2 h_f\sum_{i\in f}r_i(\phi_i^2+\Theta_f^2),\qquad
 E(s)=\sum_{|o_f|>s} E_f .
$$

**定理。** 固定 $S>1$ 及 $0<\gamma<1$。存在 $\eta(S,\gamma)>0$，若与开环带相交的每个闭三角形直径至多 $\eta R$，则
$$
                         E(SR)\le S^{-2\gamma} E(R).                 \tag{1}
$$
只要每个连续倍率 $S$ 的环带分别满足假设，便可连乘。更精确地，网格与 $R$ 相比的最大直径趋于零时，$E(SR)/E(R)$ 的上极限至多 $S^{-2}$。比值只计 $E(R)>0$ 的情形。

**证明安排。** 反证时缩放坐标与速度使 $R=1,E(1)=1$，令最大直径 $m\to0$。全程只在开环带 $A=\{1<|z|<S\}$ 的紧子集作局部估计。每次涉及邻面，可先把紧集略微加厚，仍留在 $A$。内圈上没控制的速度不参与这些局部估计。

## 2. 从面能量控制两个梯度

有向内边 $e=i\to j$ 长 $d=r_i+r_j$，单位向量 $n$，逆时针直角旋转为 $J$，接触点 $p_e$。两侧左、右面记为 $f,g$。公共对偶段 $o_g o_f$ 沿 $Jn$，长度 $D=h_f+h_g$，电导 $w=D/d$。记 $\xi_e=\phi_j-\phi_i$。由 [MOTION 式 (2)、(3)](../four/MOTION.md)，
$$
 \Theta_f-\Theta_g=w\xi_e,\qquad
 \sum_{e\text{ 局部}}w|u_j-u_i|^2\le1,\qquad
 \sum_{e\text{ 局部}} w d^2\omega_e^2\le1 .                        \tag{2}
$$
这里边无向计一次，两个邻面均须在受控范围。取非负 Lipschitz 截断 $\chi$ 支撑在 $A$ 内，$\chi_e=\chi(p_e)$，$L$ 为 Lipschitz 常数。分部求和有
$$
 \sum_e w\xi_e^2\chi_e^2
    =\sum_f \Theta_f\sum_{e\in\partial f}\xi_e
                          (\chi_e^2-\min_{b\in\partial f}\chi_b^2).
$$
右侧 $\xi_e$ 以面边界定向，因和为零可减常数。一个面三个接触点在半径 $h_f$ 的圆上，故括号至多 $4Lh_f\chi_e$。Cauchy 不等式用
$\sum_{f,e} h_f d\Theta_f^2\le1$，得到
$$
                         \sum_e w\xi_e^2\chi_e^2\le16L^2.          \tag{3}
$$
此处只有支撑相邻的面参与。这个估计用接触点作截断，避开了把小圆的 $\phi_i^2$ 乘以大邻圆面积的误差。令 $\chi$ 在任一固定的局部区域取 1，可在其中随时使用 (3)。

## 3. 速度的紧性与能量弱下界

一个面以 $o_f$ 连三个切点，靠顶点 $i$ 的两小三角形并入 $i$ 的单元。把 $u_i$ 延为单元常值，记为 $U_m$。单元分界为上述对偶段，平行于相应 $Jn$。对任意短平移 $a=\ell v$，$|v|=1$，有局部估计
$$
         \int_K |U_m(z+a)-U_m(z)|^2\,dz\le\ell(\ell+2m).          \tag{4}
$$
事实上一般平移线段每次跨边时，沿行进方向的两个单元中心投影增加 $d|n\cdot v|$，累加不超过 $\ell+2m$。对速度增量和用此权作 Cauchy。对于一条对偶段，起点集合的面积为 $\ell D|n\cdot v|$，恰好消去分母中投影，得 (4)。平行或恰过端点的例外起点为零测。

选一个内部小方块上 $U_m$ 的均值作常向量，从全部速度中减掉它。这样不影响能量或闭路面积，外边所有点虽为同一速度，边项仍为零。对固定的内部小方块，把 (4) 对方块内位移积分并除以方块面积，给出减去本块均值后的 $L^2$ 有界性。沿有限条彼此正面积交叠的方块链，可控制任意紧集上的均值和 $L^2$ 范数。再用边长趋零的方块均值分片逼近，(4) 给出误差平方的上极限为 $O(\ell^2)$，其中 $\ell$ 为分片边长。对固定分割取有限维收敛子列，对穷尽的紧集和分割作对角选取，得
$$
                     U_m\to U\quad\text{局部强 }L^2.
$$
同时取 $\sum_f E_f\delta_{o_f}$ 在 $A$ 内的弱极限为非负测度 $\mu$。

以下给出无损常数的能量下界。对光滑紧支撑矩阵场 $B$，
$$
 \langle \nabla U_m,B\rangle
       =\sum_e (u_j-u_i)\cdot\int_{o_g}^{o_f} B n\,ds .
$$
这里 $ds$ 是无向长度元。先把 $U_m$ 换成同一分片上的单元中心 $z_i$，它局部一致趋于恒等映射。由上式可知张量测度
$$
                   \sum_e d D\,n n^{\mathsf T}\,\delta_{p_e}
                                    \ \longrightarrow\ I\,dz.    \tag{5}
$$
从段平均换为接触点值的误差趋零，因为局部 $\sum dD$ 有界，每一对偶段两侧对应三角形面积之和即 $dD/2$。同理速度的配对式可换成点值，误差用 (2) 控制。对任意非负光滑紧支撑 $\lambda$ 和任意光滑 $B$，逐边用平方配方法，
$$
 2\langle\nabla U,\lambda B\rangle-\int_A\lambda |B|^2\,dz
 \le\limsup\sum_e \lambda(p_e) w |u_j-u_i|^2
 \le\int_A\lambda\,d\mu .
$$
最后一步按 $h_f/d,h_g/d$ 分向两面，用面能量和 $\lambda$ 的局部一致连续性。取 $\lambda$ 局部等于 1 并对 $B$ 的倍数优化，得 $\nabla U$ 局部平方可积。再令 $B$ 逼近 $\nabla U$，可得
$$
                           |\nabla U|^2 dz\le\mu .                \tag{6}
$$
矩阵范数为 Frobenius 范数。


## 4. 闭路面积的极限

令 $\Lambda$ 为平面上的光滑函数，在内球附近为零，在外球附近及以外为常数，梯度紧支于 $A$。记 $\Lambda_f=\Lambda(o_f)$，$\Lambda_i=\Lambda(z_i)$。对 [MOTION](../four/MOTION.md) 的面能量恒等式分部求和，
$$
 \sum_f \Lambda_f E_f
     =\sum_{e}(\Lambda_f-\Lambda_g)
            \left([u_i,u_j]+d\omega_e(q_i-q_j)\right).             \tag{7}
$$
外边速度相同且无半径变化，内边权零。右侧只在局部求和。

先证修正项为 $o(1)$。展开
$$
 d(q_i-q_j)=r_i^2\phi_i-r_j^2\phi_j-r_i r_j\xi_e .
$$
最后一项对 (7) 的贡献绝对值至多
$$
 C m^2\sum_e w d|\omega_e\xi_e|=O(m^2)
$$
由 (2)、(3) 即得。前两项在每点按所有朝外的边合并。使用
$$
 \omega_e(\Lambda_f-\Lambda_g)
   =\Theta_f(\Lambda_f-\Lambda_i)-\Theta_g(\Lambda_g-\Lambda_i)
     -\frac{\xi_e}d[h_f(\Lambda_f-\Lambda_i)+h_g(\Lambda_g-\Lambda_i)] .
$$
前两项在点的整环中抵消，后项绝对值至多 $C w d |\xi_e|$，因 $|o_f-z_i|=\sqrt{r_i^2+h_f^2}\le 2d$。于是余项至多
$$
 C\left(\sum w\xi_e^2\right)^{1/2}
      \left(\sum_{i,e\ni i} w d^2 r_i^4\phi_i^2\right)^{1/2}
       =O(m^2).
$$
这里 $d r_i^3=O(m^4)$，而 $\sum_{i,e\ni i} w d r_i\phi_i^2\le1$。求和可局限在略扩后的紧集，因恒值区域各差均为零。

对 (7) 第一项，将 $[u_i,u_j]$ 写为 $[u_b,u_j-u_i]$，其中 $b$ 是两端半径较大者。取局部逼近 $U$ 的光滑向量场 $V$，可先换 $u_b$ 为 $V(p_e)$。误差由 (2) 和
$$
 \sum dD |u_b-V(p_e)|^2
        \le C\int_{K'}|U_m-V|^2 dz+o_V(1)
$$
控制，其中 $K'$ 是略扩的紧集。确实 $b$ 端单元中与这条边对应的两个小三角形面积和为 $r_b D/2\ge dD/4$，且不与其他边对应部分重叠。换完后有
$$
 \Lambda_f-\Lambda_g=\int_{o_g}^{o_f}\nabla\Lambda\cdot Jn\,ds.
$$
取 $V$ 固定，按上节的梯度配对收敛，再使 $V\to U$，得到
$$
 \boxed{\quad
 \lim_m\sum_f \Lambda_f E_f
      =\int_A\big(\Lambda_y[U,U_x]-\Lambda_x[U,U_y]\big)\,dz .
 \quad}                                                          \tag{8}
$$

当 $\Lambda$ 紧支于 $A$，右侧分部积分为 $\int 2\Lambda\det\nabla U\,dz$，对局部平方可积弱导数可先光滑逼近再取极限。由 (6) 及 $2\det B\le |B|^2$，故
$$
               \mu=|\nabla U|^2 dz=2\det\nabla U\,dz .
$$
特别地几乎处处 $U_y=JU_x$。这里同时排除了能量向点、曲线或微观振荡的损失。没有假定速度插值预先共形。

## 5. 外侧能量与衰减

对 $0<t<\log S$，再取子列使 $E(e^t)$ 趋于某个非增函数 $e(t)$ 的几乎处处值。可从有理点取子列再用单调性。因上一节的测度极限无圆周原子，$e$ 有局部绝对连续代表，取对数极坐标 $U(t,\theta)=U(e^t e^{\mathrm i\theta})$，有
$$
       -e'(t)=\int_0^{2\pi} (|U_t|^2+|U_\theta|^2)d\theta
             =2\int_0^{2\pi}|U_\theta|^2\,d\theta
$$
几乎处处成立。为定出可能逃出环带的常数部分，在 (8) 代入 $\Lambda(z)=\int_{-\infty}^{\log|z|}b(t)\,dt$，$b$ 为任意支撑在 $(0,\log S)$ 的光滑函数。左端是 $\int b(t)e(t)dt$，右端是 $-\int b(t)\int [U,U_\theta]\,d\theta\,dt$。于是几乎处处
$$
 e(t)=-\int_0^{2\pi}[U,U_\theta]\,d\theta
        \le \int_0^{2\pi}|U_\theta|^2\,d\theta=-\tfrac12 e'(t).
$$
不等式先减圆周均值，再用 Cauchy 与周期 Wirtinger，后者把 Fourier 展开的各个非零频率平方至少为 1 代入即可。故 $e(t)\le e^{-2t}$，用到了 $e(0+)\le1$。由单调性让 $t\uparrow\log S$，任何相应子列的 $\limsup E(S)$ 至多 $S^{-2}$，定理得证。

## 6. 证明范围

这一路线没有将离散旋转 $\omega_e$ 当成按 $h_f,h_g$ 同侧权重的 $\Theta$ 平均。真实恒等式是 $\omega_e=(h_g\Theta_f+h_f\Theta_g)/(h_f+h_g)$，权重对调。错误地使用同侧 Jensen 会把外侧能量估得过小。上面的接触点截断 (3) 和逐顶点消项避开了这个问题。

定理 (1) 给出相对于本层半径很小的网格环带中可连乘的结论。最优布局允许一个大盘跨越许多层，还可能有每一层都出现同阶大盘的情形。这里没有证明能把那些层替换为满足本定理的层，也没有把对数速度的平方积分界换成所有尺寸圆的填充成本变化界。因此尚不能由此推出全尺度的接缝排除，更没有直接证明全前缀最优。

