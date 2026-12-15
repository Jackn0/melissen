# 最优圆心与空白面积的同一极限分布

沿用 [恢复定理](RECOVERY.md) 的容器 $\Omega$、归一方式、$q,H_*$，以及任一收敛到 $P$ 的最优布局子列 $P_j$。记 $\mu=H^d|_{K(P)}$，$\mu(\overline\Omega)=H_*$，$a=(1-d/2)q H_*$。固定圆数用 $t_j=(a/N_j)^{1/d}$，阈值问题用给定的 $t_j$ 并只保留半径大于它的盘，$N_j$ 表示所留盘数。两种情形均有 $t_j^d N_j\to a$。

**结论。** 记 $E_j=\Omega\setminus\bigcup P_j$，$c_B,r_B$ 为各盘圆心、半径，$dx$ 为平面面积。沿该子列有弱收敛
$$
 \boxed{\displaystyle
       \frac1{N_j}\sum_{B\in P_j}\delta_{c_B}\ \longrightarrow\ \frac\mu{H_*},
         \qquad \frac{\mathbf1_{E_j}\,dx}{|E_j|}\ \longrightarrow\ \frac\mu{H_*}.}
                                                                  \tag{1}
$$
而且对固定圆数最优者，有
$$
                 \#\{B:r_B\le t_j\}=o(N_j).                      \tag{2}
$$
该断言不把最小半径等同于 $t_j$，无需知道每个最优布局是否唯一。三切空隙的 $\mu$ 由 [尖锐测度定理](SHARP_H.md) 唯一确定，故该情形不需要再选子列。

**证明。** 令 $\omega_B$ 为盘内均匀概率测度，任意 $u>0$ 下给同一布局计算成本测度
$$
       \eta_j(u)=\mathbf1_{E_j}\,dx/\pi
                     +\sum_B\min(r_B^2,u^2)\omega_B .
$$
恢复定理给 $t_j^{d-2}\eta_j(t_j)\to q\mu$。固定 $\lambda>1$。按测度不等式 $\eta_j(t_j)\le\eta_j(\lambda t_j)\le\lambda^2\eta_j(t_j)$，放大后的测度仍有界并可再抽子列。任何弱极限都满足
$$
       \lim t_j^{d-2}\eta_j(\lambda t_j)\ \ge\ \lambda^{2-d}q\,\mu .
$$
这里使用恢复定理第 1 节的局部下界，其证明在新阈值不要求布局再最优。确实极限盘族 $P$、有限 $\mu$ 不变，而按新阈值归一的弱极限是有限测度。若在某正 $\mu$ 质量集上不足 $q\mu$，取紧子集，在其正密度尺度用底迹定理放大，并对原布局作对角抽取。[切向稿 (14)](../four/TANGENT.md) 只用三枚实际盘的收敛、局部成本弱极限及新阈值与放大尺度的比趋零，仍给同样的矛盾。若新阈值以下有盘，保留它们的成本也正是其空白成本，裁切中可直接使用。

记 $\sigma_j=t_j^d\sum_{r_B>t_j}\omega_B$。逐盘有
$$
 t_j^{d-2}(\eta_j(\lambda t_j)-\eta_j(t_j))
                             \le(\lambda^2-1)\sigma_j .
$$
故 $\sigma_j$ 任意弱极限 $\sigma$ 满足
$$
          \sigma\ \ge\ q\,\frac{\lambda^{2-d}-1}{\lambda^2-1}\mu
              \quad\Longrightarrow\quad \sigma\ge(1-d/2)q\,\mu .
$$
对每个 $\lambda$ 只需在给定 $\sigma$ 的子列内抽取相应的成本极限，故可令 $\lambda\downarrow1$。右端总质量恰为 $a$，左端至多 $a$，所以取等且得到 (2)。把全部盘都计入 $\sigma_j$ 也有相同极限。对连续测试函数，半径小于 $\epsilon$ 的各盘换成中心只损失连续模，余下至多 $|\Omega|/(\pi\epsilon^2)$ 枚，权重总和趋零。由此得到 (1) 第一式。

从 $t_j^{d-2}\eta_j(t_j)$ 减去 $\sigma_j$，再去掉质量至多 $t_j^d\#\{B:r_B\le t_j\}=o(1)$ 的部分，余下恰为 $t_j^{d-2}\mathbf1_{E_j}dx/\pi$，故其极限为 $(d/2)q\mu$。按总质量归一得到 (1) 第二式。特别地，即使在三角形中还未证明极限盘族唯一，任一连续函数在最优圆心上的平均与它在该最优布局空白上的面积平均之差都趋于零。否则取违反子列再抽取收敛子列即可。
