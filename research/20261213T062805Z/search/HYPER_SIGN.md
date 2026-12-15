# 双壁坐标下的周期核与混合导数

本稿使用 [条带半胞质量表](../review/cusp/mass.dat)，需配合该表自身的独立质量证明。对表给定的测度上下界，积分核与混合偏导数的符号由下述整数区间程序给出。此处不处理 $F_{ab}$，也不单独推出指数等号。

## 1. 归一化与待证项

在 $\mathbb H^3$ 取坐标 $(x,y,z)$，$z>0$。边界面上两黑墙为 $x=\pm1$，另外两枚单位黑圆在 $(0,0)$ 和 $(0,2)$。取双向阿波罗剩余集上维数 $d=d_A$ 的 Hausdorff 测度 $\mu$。用 [数值维数界](../theory/ASYMPTOTIC.md) 中的较宽区间
$$
                   1.305686\le d\le 1.305687 .
$$
测度关于 $\xi=0$、$\eta=0$ 和 $\eta=1$ 对称，沿 $\eta$ 有周期 2。取任一正比例的归一，令
$$
 F(a,b,c)=\int\left(\frac{z}{(x-\xi)^2+(y-\eta)^2+z^2}\right)^d
               d\mu(\xi,\eta),\quad
 a=\frac{1+x}{z},\quad b=\frac{1-x}{z},\quad
 c=\frac{x^2+y^2+z^2-1}{2z}.
$$
于是 $z=2/(a+b), x=(a-b)/(a+b), T=y^2=1+2zc-x^2-z^2$。积分在 $y=0$ 为偶解析函数，按 $T$ 作局部延拓取导数。限定
$$
             a\le b\le c,\quad 0\le y\le1,
 \quad\text{即}\quad x\le0,\quad(x+1)^2+y^2+z^2\ge4,\quad 0\le y\le1.            \tag{1}
$$
这里允许 $a<0$。目标为
$$
 \boxed{F_{ac}<0,\qquad F_{bc}<0,\qquad F_c\ge0,\qquad
                    F_{cc}|_{y=1}<0 .}                           \tag{2}
$$
$F_c=0$ 当且仅当 $y=1$，即 $c=c_*=(4+(a-b)^2)/(4(a+b))$。

## 2. 傅里叶系数的初等表示

记 $R^2=(x-\xi)^2+z^2$。$x\le-1$ 时 $R^2\ge3$，而 $-1\le x\le0$ 时 $z^2\ge2$，故总有 $R\ge\sqrt2$。把 $\mu$ 限于一周期 $0\le\eta\le2$ 得 $\mu_0$。横边及墙都是 $d$ 维零测。周期化 $g_R(t)=(R^2+t^2)^{-d}$，再用 $\eta$ 的反射对称，得到
$$
 F=z^d\int \left[H_0(R)+
    \sum_{m\ge1} H_m(R)\cos(\pi m\eta)\cos(\pi m y)\right]d\mu_0 .
                                                                    \tag{3}
$$
这里 $H_0=\frac12\int_\mathbb R g_R(t)\,dt$，而对 $m\ge1$，
$$
 \begin{aligned}
 H_m(R)&=\int_{\mathbb R}g_R(t)e^{-i\pi m t}\,dt
       =C_d\,m^{d-1}R^{-d}e^{-\pi mR}L(\pi mR),\\
 C_d&=\frac{2\pi^d}{2^d\Gamma(d)},\qquad
 L(k)=\frac{1}{\Gamma(d)}\int_0^\infty
         t^{d-1}e^{-t}(1+t/(2k))^{d-1}dt .
 \end{aligned}                                                     \tag{4}
$$
为证明公式，可以写 $g_R=(R+it)^{-d}(R-it)^{-d}$，用 Gamma 积分表示两个因子。分别取积分变量 $v$ 和 $w$，在傅里叶积分中先插入 $e^{-\varepsilon t^2}$，绝对可积。对 $t$ 的高斯积分得 $\sqrt{\pi/\varepsilon}\,e^{-(v-w+\pi m)^2/(4\varepsilon)}$。令 $\varepsilon\downarrow0$，在 $w$ 变量使用质量 $2\pi$ 的近似恒等核。$w^{d-1}e^{-Rw}$ 延拓到负半轴为零是有界连续函数，对 $v$ 另有可积因子，故极限存在。所得
$$
       \frac{2\pi e^{-\pi mR}}{\Gamma(d)^2}
           \int_0^\infty e^{-2Rv}v^{d-1}(v+\pi m)^{d-1}dv
$$
用 $t=2Rv$ 即得 (4)。周期函数傅里叶系数因此指数衰减，绝对收敛到原函数。在 $R$ 有正下界的各局部邻域，后述 $T$ 导数至二阶及 $R$ 一阶也可逐项计算。$T=0$ 时偶解析延拓可由 $\cos(\pi m\sqrt T)$ 的整级数和指数衰减直接得出。

记 $A_1=d(d-1)/2$，$A_2=d(d+1)(d-1)(2-d)/8$。由 $0<d-1<1$，在非负半轴用二次 Taylor 下界与一次上界，并把导数移入积分，
$$
 \begin{aligned}
 1+A_1/k-A_2/k^2\le L(k)\le1+A_1/k,\qquad
 L(k)\ge1,\quad 0\le-kL'(k)/L(k)\le A_1/k.                    \tag{5}
 \end{aligned}
$$
因此
$$
 \kappa_m(R)=-\frac{H_m'(R)}{R H_m(R)}
       =\frac{\pi m}R+\frac{d+e_m}{R^2},\qquad
             0\le e_m\le\frac{A_1}{\pi mR}.                   \tag{6}
$$

## 3. 混合偏导

记 $S_m=\sin(\pi m y)/(\pi m y)$，在零处取 1，$D_m=-\partial_T S_m$。定义 $M_m=-\cos(\pi m\eta)$。有
$$
 F_c=\pi^2 z^{d+1}\int\sum_{m\ge1}m^2H_m(R)M_m S_m\,d\mu_0.
                                                                    \tag{7}
$$
令 $i=a,b$ 分别对应 $l=1,-1$，记
$$
 P_l=(x-l)^2+z^2,\qquad Q_l=(x-l)(x-\xi)+z^2.
$$
直接求偏导得到
$$
 z_i=-z^2/2,\quad x_i=-z(x-l)/2,\quad
 T_i=z(P_l-T)/2,\quad R_i=-zQ_l/(2R).
$$
故
$$
 -F_{ic}=\frac{\pi^2 z^{d+2}}2
       \int\sum_{m\ge1}m^2H_m M_m
             [S_m(d+1-Q_l\kappa_m)+(P_l-T)D_m]d\mu_0.          \tag{8}
$$
式 (7) 的积分再除以 $S_1$ 后延拓到 $y=1$。因为 $S_1>0$ 在 $0\le y<1$，且 $D_1(1)=1/2$、$\partial_c T=2z$，只要这个延拓的系数严格为正，就同时推出 $F_c$ 和 $F_{cc}|_{y=1}$ 的结论。延拓仅需下式的连续比值
$$
 S_2/S_1=\cos(\pi y),\quad |S_m/S_1|\le1,\quad
 D_2=D_1\cos(\pi y)+(\pi^2/2)S_1^2 .
$$
中间的界由 $|\sin m\theta|\le m|\sin\theta|$。另外
$$
 |D_m|\le m^2\pi^2/6,\qquad
 |D_m|\le(1+S_1)/(2T)\quad(T>0).
$$
第一式把 $S_m$ 写成 $\int_0^1\cos(\pi m yv)dv$ 微分即可。第二式用 $2T D_m=S_m-\cos(\pi my)$。$D_1$ 对 $y\in[0,1]$ 单调递减，因为它等于 $(\pi^2/2)\int_0^1 v^2S_1(yv)dv$，而 $S_1(y)$ 在该段单调递减。

## 4. 无穷域的闭坐标

置
$$
  u=1/\sqrt{(x+1)^2+z^2},\quad w=(-x-1)u,\quad
  h=1+\xi,\quad j=1+l\in\{2,0\}.
$$
取闭域
$$
 0\le u\le.578,\quad -u\le w\le1,\quad 0\le y\le1,\qquad
                      u^2(4-y^2)\le1 .                           \tag{9}
$$
所有实际点在其中。写
$$
 \begin{aligned}
 \rho^2&=u^2R^2=1+hu(2w+hu)\ge1-u^2,\quad W=1/R=u/\rho\le.708,\\
 \Delta&=R-1/u=h(2w+hu)/(1+\rho),
         \qquad -u/(1+\sqrt{1-u^2})\le\Delta\le2,\\
 U_l&=u^2(P_l-T)=1+2juw+j^2u^2-u^2T\ge1-u^2T,\\
 V_l&=u^2Q_l=1+uw(h+j)+u^2hj\ge1-2u^2 .
 \end{aligned}
$$
$\rho^2$ 的下界用 $h^2-2h\ge-1$，$\Delta$ 上界用 $R\le1/u+h$，另两式用 $w\ge-u$ 和 $0\le h\le2$。全部在 $u=0$ 作连续延拓。

令 $K=\rho^{-d}e^{-\pi\Delta}$，$E=e^{-\pi R}$，$L_m=L(\pi mR)$。式 (7) 除 $S_1$ 后以及式 (8) 再乘 $u^2$，都略去正因子 $C_d u^d e^{-\pi/u}$ 和外部正倍数。对应三个待验表达式是
$$
             \int K\sum_{m\ge1} m^{d+1}E^{m-1} L_m M_m Z_m\,d\mu_0,
                                                                   \tag{10}
$$
其中第一式 $Z_m=S_m/S_1$，其余两式分别取 $l=1,-1$，
$$
             Z_m=S_m[(d+1)u^2-V_l\kappa_m]+U_l D_m .
$$

**尾项。** 给 $m\ge3$，第一式取 $B=1$，其余两式取
$$
 B=S_1\max((d+1)u^2,V_l\overline\kappa_3)
       +U_l\min(15,(1+S_1)/(2T)).
$$
$T=0$ 附近后一项可直接用 15。上横线表示将 (6) 的 $e_m$ 替换为上界。因 $\kappa_m\le(m/3)\overline\kappa_3$ 且 $V_l,U_l\ge0$，有 $|Z_m|\le(m/3)^2 B$。利用 $E\le e^{-\pi\sqrt2}<.012$，在每个点有
$$
 \left|\sum_{m\ge3}m^{d+1}E^{m-1}L_m M_m Z_m\right|
 \le \frac{3^{d+1}(1+A_1/(3\pi\sqrt2)) E^2 B}
                  {1-(4/3)^{d+3}E}
 \le 14 E^2 B .                                                    \tag{11}
$$
所用简单数界由 [hp_bounds.py](hp_bounds.py) 的有理幂和正指数 Taylor 下界确认。

## 5. 核验细节

[质量表转换](hp_convert.hpp) 读取每一小片的 $\xi,\eta$ 在半胞 $[0,1]\times[0,2]$ 内的闭盒及质量区间，全部按 $10^{-12}$ 整数给出，半胞总质量归一为 1。以 $\xi$ 盒中点为准分箱，各箱的真实横坐标包围仍取所含小片横坐标盒的并的凸包。逐片用余弦单调分段求 $M_1,M_2$ 的正、负部界，乘小片质量求和。对各箱保留其总质量上界用于 (11)，正、负部积分各自的区间用于 (10) 的前两项。关于 $\xi=0$ 的对称箱分别以 $h=1\pm\xi$ 使用。因仅取符号，归一到半胞总量为 1 的常数无碍。

[核验器](hp_verify.cpp) 使用 [dyadic.hpp](../edge/dyadic.hpp) 的 $2^{-36}$ 定点区间。对 (9) 闭二分，每盒将三个 (10) 逐箱求和，前两项按 (5)、(6) 向外包围，尾项按 (11) 扣减。$2^{d+1}$ 使用 $[4.94,4.95]$。三个下端都严格正方可通过，否则继续分裂或报错。偏导数和指数极小时的舍入问题已由取掉公共正因子解决。

* $\log\rho$ 用 $v=(\rho-1)/(\rho+1)$，检查 $|v|<.4$，对 $2\sum_{k\ge0}v^{2k+1}/(2k+1)$ 取 $0\le k\le13$ 后两侧各加两个定点单位。
* $e^x$ 在 $x<-26$ 时包在零和一个定点单位间，其余检查 $x\le8$，在 $x/64$ 展到 12 阶并各侧放宽一个单位，再作六次平方。
* $S_1,D_1,\cos(\pi y)$ 用 $q=\pi^2 y^2$ 的十五次 $S_1$、余弦级数和前一个多项式的 $T$ 导数。对各量余项绝对值不超过 $16(22/7)^{32}/32!<2^{-36}$，按端点单调性求值。

## 6. 复算记录

在本目录运行

~~~sh
python3 -B hp_bounds.py
c++ -std=c++17 -O3 -Wall -Wextra -ftrapv hp_verify.cpp -o hp_verify
./hp_verify ../review/cusp/mass.dat 128
~~~

[常数记录](hp_bounds.log) 通过。[三元核验](hp_proof.log) 读入 12,997 条质量盒，128 个非空分箱，全部质量上下界的定点整数为 $68\,719\,118\,387$ 和 $68\,719\,834\,932$，比例单位 $2^{-36}$。在第 4 节的闭域比较 (10)，共 7,469 盒，3,735 个通过叶，最大深度 17，无未决。由 (7)、(8) 得 (2)。

[采样程序](hp_test.py) 与 [扫描](hp_scan.py) 曾用 619,896 枚小盘的计数近似做符号探索，证明和上述复算均不依赖这些浮点结果。
