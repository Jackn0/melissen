# 相切网格速度的逐面面积恒等式

本稿讨论三圆心面组成的正向网格，允许孔。平面向量记为复数或坐标对，$[u,v]=\det(u,v)$，$J$ 是逆时针直角旋转。各中心和半径在所考察的时刻沿着保持边相切的可微运动，记
$$
 z_i=\text{圆心},\quad u_i=\dot z_i,\quad
 q_i=\dot r_i,\quad \phi_i=q_i/r_i.
$$
每条边 $i\to j$ 记 $d=r_i+r_j$、$n=(z_j-z_i)/d$、$\omega_{ij}$ 为该方向的角速度。反向的 $\omega$ 相同。于是
$$
                  u_j-u_i=(q_i+q_j)n+d\omega_{ij}Jn .        \tag{1}
$$
每个有向面 $f=ijk$ 取逆时针边界。内切半径 $h=h_f=\sqrt{r_i r_j r_k/(r_i+r_j+r_k)}$。沿该面的三条边，
$$
            \Theta_f=\omega_{ij}+\frac{h}{d}(\phi_j-\phi_i)    \tag{2}
$$
与边的选择无关。可由 [角微分](STRIP_DECAY.md) 第 2 节得出。下文也给出直接几何理由。

**定理。** 反对称边量
$$
             \beta_{ij}=[u_i,u_j]-d\omega_{ij}(q_j-q_i)
$$
满足逐面的恒等式
$$
 \boxed{\quad
 \sum_{ij\in\partial f}\beta_{ij}
   =2h\sum_{i\in f}r_i(\phi_i^2+\Theta_f^2)
   =\sum_{ij\in\partial f}\frac hd
       \left[|u_j-u_i|^2+(r_i r_j-h^2)(\phi_j-\phi_i)^2\right].
       \quad}                                                 \tag{3}
$$
各项非负，因 $h^2<r_i r_j$。对任意一组面求和，仅留下边界的 $\beta$。特别地，任一有三角剖分的圆盘子域中，给定边界盘速度就确定整个网格的总能量。边量中的附加项有旋转几何含义，不能在任意开区域中直接省去。

## 1. 面内的共同速度

将面内心记为 $o$。设存在平面向量 $U$ 和实数 $\Theta$，满足
$$
                   u_i-U=(\phi_i I+\Theta J)(z_i-o)           \tag{4}
$$
对该面全部三个顶点成立。对某条逆时针向边，有 $z_i-o=-r_i n-hJn$，$z_j-o=r_j n-hJn$。将 (4) 两式相减，与 (1) 核对，即得 (2)。

证明 (4) 的存在只需线性代数。先让 $\phi_i$ 任意，$U,\Theta$ 也任意，由 (4) 定义 $u_i$，必满足三条边的距离一阶条件。反向对给定 $\phi_i$，两个满足条件的 $u$ 系列相差三角形的一阶刚体运动，即绕 $o$ 旋转加上平移。可固定一条边为基边，扣去相应刚体运动后第三点速度与两条不平行边同时垂直，故为零。这些刚体运动正是 $U,\Theta$ 的自由度。故 (4) 有解，并再次得到 (2)。

## 2. 边界的有向面积

先取一条边。记 $p=r_i r_j,\ \eta=\phi_j-\phi_i,\ \bar\phi=(q_i+q_j)/d$。由 (4)，
$$
 [u_i-U,u_j-U]=h d(\phi_i\phi_j+\Theta^2)+(p-h^2)\Theta\eta .
$$
代入 $\Theta=\omega+h\eta/d$ 及 $\phi_i\phi_j=\bar\phi^2+(r_i-r_j)\bar\phi\eta/d-p\eta^2/d^2$，得到
$$
 [u_i-U,u_j-U]
 =\frac hd |u_j-u_i|^2+h(r_i-r_j)\bar\phi\eta+(p+h^2)\omega\eta .
$$
用 $(r_i-r_j)d\bar\phi=r_i^2\phi_i-r_j^2\phi_j+p\eta$，并在 $h^2\omega\eta$ 里改用 $\omega=\Theta-h\eta/d$，可将后一行改写成
$$
 \begin{aligned}
 &\frac hd \left[|u_j-u_i|^2+(p-h^2)\eta^2\right]
      +d\omega(q_j-q_i)\\
 &\hspace{15mm}+\Theta\left[r_i^2\phi_i-r_j^2\phi_j+h^2\eta\right].
 \end{aligned}
$$
这里使用 $p\eta+r_j^2\phi_j-r_i^2\phi_i=d(q_j-q_i)$。对面求和，$\Theta$ 所乘的差分全部抵消，平移 $U$ 不改变三角形的有向面积，因此得到 (3) 最后一个表达式。再按 (1)、(2) 将其中每边的项展开为
$$
           h(r_i\phi_i^2+r_j\phi_j^2)+hd\Theta^2-2h^2\Theta\eta.
$$
末项求和亦为零，遂有 (3) 的第一个表达式。

## 3. 闭路与投影长度

每条边 $i\to j$ 在速度平面内取折线
$$
                  u_i,\quad u_i+q_i n,\quad
                  u_j-q_j n,\quad u_j .
$$
其三段相邻向量端点的行列式相加恰等于 $\beta_{ij}$，直接用 (1) 即得。对于闭路，$\sum\beta$ 恰为此拼接折线有向面积的两倍。它的总长至多
$$
              \sum_{ij}\left(|q_i|+d|\omega_{ij}|+|q_j|\right).
$$
故若网格外边全固定，内孔边界一条，则
$$
  \sum_{f}h_f\sum_{i\in f}r_i(\phi_i^2+\Theta_f^2)
  \le\frac1{4\pi}
   \left[\sum_{ij\text{ 孔边}}\left(|q_i|+d|\omega_{ij}|+|q_j|\right)\right]^2 .
                                                               \tag{5}
$$
有向面积等周界可直接用弧长参数及周期 Wirtinger。也可保留较尖锐的
$$
 \sum_{ij\text{ 孔边}}\beta_{ij}
 \ \le\ \frac1{2\pi}\left(\sum_{ij\text{ 孔边}}|u_j-u_i|\right)^2
       +\sum_{ij\text{ 孔边}}d|\omega_{ij}|\,|q_j-q_i| .
$$
这里只要求网格每个保留面正向，局部或整体展开是否重叠不影响代数。

**注。** 这是一阶运动的二次型恒等式，不自动比较不同接触图。若希望从中得到宏观大圆间隔的全尺度推广，还需控制经过多层网格后速度能量的衰减率。
