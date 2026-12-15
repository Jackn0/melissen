# 三角形的奇次方向亏损与覆盖率

**定理。** 三边为 $a,b,c$、面积为 $A$ 的任意三角形，任意 $N\ge1$ 圆盘布局的覆盖率 $\eta$ 满足
$$
 \eta \ \le\ \frac1{1+\dfrac1{2N}+
 \dfrac{\pi(a^3+b^3+c^3)}{48A(a+b+c)N^{3/2}}}
 \ <\ \frac{2N}{2N+1}. \tag{1}
$$
它在小圆数时可与[物理面幂律](../profile/PHYSICAL.md) 取优。在已有全局最优证明的实例，直接计算贪心值更好。

## 1. 支持函数的半范数

对一凸多边形 $K$ 定义 $h(\theta)=\max_{x\in K}x\cdot(\cos\theta,\sin\theta)$，面积 $A_K$、周长 $P_K$。分段算得
$$
 P_K=\int_0^{2\pi}h,\qquad 2A_K=\int_0^{2\pi}(h^2-h'^2).
$$
事实上在由同一顶点支撑的角区间内 $h''+h=0$，导数在边法向跳高相应的边长。故广义 $h''+h$ 是按法向记录的边长点质量。直接逐段积分、分部积分，第二式即有向三角面积和。平移不影响两式。置
$$
 D(h)=\left(\int h\right)^2-2\pi\int(h^2-h'^2).
$$
这个二次型在连续、分段光滑的周期函数上非负。减去均值时常数部分相消，再应用周期 Wirtinger 不等式即得。因此 $D^{1/2}$ 为半范数。又令 $h_+(\theta)=(h(\theta)+h(\theta+\pi))/2,\ h_-=h-h_+$，由平移 $\pi$ 后被积交叉项反号，有 $D(h)=D(h_+)+D(h_-)$。$h_+$ 对应中心对称的 $(K+(-K))/2$，这里加法为 Minkowski 和，支持函数直接相加。若在原点对称的两个方向边长为 $l,l'$，对称化后两方向各有边长 $(l+l')/2$。

## 2. 固定的奇次分量

对三角形 $T$ 的任一凸分割，各格支持函数为 $h_i$，三角形支持函数为 $h_T$。因为每条内边在两个反向法向各计一次，故
$$
 (\partial_\theta^2+1)\left(\sum_i h_{i,-}-h_{T,-}\right)=0 .
$$
括号内的函数只差平移项 $u\cos\theta+v\sin\theta$，它属于 $D$ 的零空间。三角形的差体 $(T+(-T))/2$ 的面积为 $3A/2$，因 $T-T$ 是以三对边向量正负为顶点的六边形，连至原点分成六个面积 $A$ 的三角形。对称化前后周长不变，故
$$
 D\left(\sum_i h_{i,-}\right)=D(h_{T,-})=4\pi(3A/2-A)=2\pi A .
$$

## 3. 偶次分量与全局估计

令 $K$ 为全部对称化格子的 Minkowski 和，支持函数 $\sum h_{i,+}$，周长 $P=\sum P_i$。其六个有向边长至少是 $a/2,b/2,c/2$ 各两次，因外墙的边长全部计入且三角形不同墙不平行。由[逐边等周亏损](POWER.md) 第 1 节，
$$
 D\left(\sum_i h_{i,+}\right)\ge\frac{\pi^2(a^3+b^3+c^3)}{12P}.
$$
故任一 $N$ 格分割都满足
$$
 \sum P_i^2-4\pi A=\sum D(h_i)\ge\frac1N D\left(\sum h_i\right)
 \ge\frac{2\pi A}N+\frac{\pi^2(a^3+b^3+c^3)}{12NP}.
$$
在 [周长平方和最小的划分](../four/DUAL.md) 上，$B=\sum P_i^2\le(a+b+c)^2$，因每步可切下足够小的角严格降低目标。由 Cauchy 有 $P\le\sqrt{NB}\le\sqrt N(a+b+c)$。最优覆盖率为 $4\pi A/B$，代回即 (1)。

## 4. 用已构造布局的覆盖率加强

已知任意可行布局的覆盖率下界 $0<\eta_0\le\eta_{\max}$，例如已构造的理想贪心布局的严格区间下端。由 $B=4\pi A/\eta_{\max}$，
$$
 P\le\sqrt{NB}\le\sqrt N\,L_*,\qquad
 L_*=\min\left(a+b+c,\sqrt{4\pi A/\eta_0}\right).
$$
因此式 (1) 加强为
$$
 \eta_{\max}\le
 \left(1+\frac1{2N}+
 \frac{\pi(a^3+b^3+c^3)}{48 A L_* N^{3/2}}\right)^{-1}. \tag{2}
$$
这里 $\eta_0$ 仅需来自某个可行解，不需要贪心最优假设。见 [独立复核](../review/ODD.md) 和 [算法说明](../ALGORITHM.md)。
