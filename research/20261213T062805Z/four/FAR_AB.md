# 有序室的 $F_{ab}$ 与 $G_{ab}$ 长程符号

沿用 [距离规约](../chamber/DISTANCE.md) 定义。这里证明在
$$
             x\le0,\quad 0\le y\le1,\quad z>0,\quad
             r=\sqrt{x^2+z^2}\ge6
$$
上，保持 $c$ 的 $F_{ab}<0$ 和保持 $y$ 的混合偏导都严格为负。后者在 $y=1$ 即 $G_{ab}<0$。本稿只需标准测度的两轴反射及纵向 2 周期，不使用数值测度表。假定 $1.3056\le d\le1.306$，由 [维数界](../theory/ASYMPTOTIC.md) 满足。记 $h=d-1/2$，$L=a+b=2/z$。

## 1. 逐频率分解

对一个纵向周期内的测度 $d\mu(\xi,\eta)$，有 $|\xi|\le1$。按周期合并其它拷贝，并利用 $(\xi,\eta)\mapsto(\xi,-\eta)$ 对称，每一点贡献写成
$$
       \frac{\sqrt\pi\Gamma(h)}{2\Gamma(d)}\,g
       \left(1+2\sum_{m\ge1} W(w)\cos(m\pi y)\cos(m\pi\eta)\right),
\quad g=z^d q^{-h},\quad q=(x-\xi)^2+z^2,\quad w=m\pi\sqrt q .
$$
这里
$$
                W(w)=\frac1{\Gamma(h)}\int_0^\infty
                  t^{h-1}\exp[-t-w^2/(4t)]\,dt .
$$
实际积分用一个半开周期，水平反射 $(\xi,\eta)\mapsto(-\xi,\eta)$ 同样保持测度。公式由周期 Fourier 系数直接得到，对 $(q+Y^2)^{-d}$ 用 Gamma 积分展开再作一维高斯 Fourier 积分，缩放得上式，换序时取绝对值的积分有限。下文指数界也说明可局部逐项微分，包括 $y^2=0$ 的延拓。

## 2. 常数项

写 $p=(1-\xi)a-(1+\xi)b$。则 $g=2^d L^{d-1}(p^2+4)^{-h}$，$p=L(x-\xi)$。有
$$
 \frac{L^2\partial_{ab}g}{g}
 =(d-1)(d-2)+\frac{4h(d-1)\xi(x-\xi)+2h(1-\xi^2)}q
 -\frac{4h(h+1)(1-\xi^2)(x-\xi)^2}{q^2}.                      \tag{1}
$$
因为 $\sqrt q\ge r-1\ge5$，右侧至多
$$
             -.212+.987|\xi|/5+1.612(1-\xi^2)/25\le-.014 .
$$
末步因二次式在 $[0,1]$ 递增。对 $\xi\ge0$，$\xi(x-\xi)\le0$，故上界改为 $-.212+1.612/25<-.147$。成对比较 $\pm\xi$，其中 $\xi\ge0$，有 $g(-\xi)/g(\xi)\le(7/5)^{2h}<1.8$，末步可用指数 $5/3$ 立方比较。因此常数项按 $g$ 权重的上述平均值至多
$$
                    -( .147+1.8\cdot .014)/2.8 < -.061 .       \tag{2}
$$

## 3. 谐波的无穷和误差

为自包含，先证
$$
   2W(w)\le3.2 w^{.31} e^{-w},\qquad |W'|,|W''|\le W
                    \qquad(w\ge15.7).                        \tag{3}
$$
令 $K_v(w)=\int_0^\infty e^{-w\cosh b}\cosh(vb)db$。代入 $t=(w/2)e^b$ 得 $W=2(w/2)^h K_h(w)/\Gamma(h)$，对原积分求导得 $-W'/W=K_{h-1}/K_h\in[0,1]$。在原积分中对 $t^{h-1}e^{-t-w^2/(4t)}$ 分部积分得 $W''=W+(2h-1)W'/w$。又 $\Gamma(h)\ge1$ 由 $t^{h-1}$ 在 $t=1$ 处的切线下界，且
$$
 K_h\le K_{3/2}=2e^{-w}\int_0^\infty(1+4u^2)e^{-2wu^2}du
       =\sqrt{\frac{\pi}{2w}}(1+1/w)e^{-w},
$$
代换 $u=\sinh(b/2)$。取 $2^{-h}<.58$、$\pi<22/7$ 即得 (3)。

下文记 $A=L\partial_a,B=L\partial_b,D_2=L^2\partial_{ab}$。特别注意 $D_2$ 并非 $AB$。有
$$
 Az=Bz=-z,\quad D_2z=2z,\qquad Ax=1-x,\quad Bx=-1-x,\quad D_2x=2x .
$$
故 $|Aq|,|Bq|\le 2q+4\sqrt q\le2.8q$，$|D_2q|\le6q+8\sqrt q+2\le8q$。于是
$$
 \begin{array}{ll}
 |Ag|,|Bg|\le 3.6g,& |D_2g|\le27g,\\
 |Aw|,|Bw|\le 1.4w,& |D_2w|\le6w.
 \end{array}
$$
例如 $D_2g/g$ 的绝对值用 $d(d+1)+5.6dh+2.8^2h(h+1)+8h$ 即足。由乘积求导、(3) 及 $w\ge15.7$，
$$
 |A(gW)|,|B(gW)|\le1.64w gW,\qquad
 |D_2(gW)|\le(27+16.08w+1.96w^2)gW\le3.2w^2 gW.                \tag{4}
$$

固定 $c$ 求导时令 $T=y^2=1+2cz-z^2-x^2$，则
$$
         AT=(x-1)^2+z^2-y^2,\quad BT=(x+1)^2+z^2-y^2,
         \qquad D_2T=2y^2-4r^2 .
$$
所以前两项绝对值至多 $(r+1)^2$，末项至多 $4r^2$。取 $C=\cos(m\pi\sqrt T)$，有 $|C'|\le(m\pi)^2/2$，$|C''|\le(m\pi)^4/12$，后者用 $\sin u-u\cos u=\int_0^u s\sin s\,ds$，在零端取极限。由 $(r+1)/\sqrt q\le7/5$、$r/\sqrt q\le6/5$ 得
$$
       |AC|,|BC|\le .98 w^2,\qquad
       |D_2C|\le(7/5)^4 w^4/12+2(6/5)^2 w^2\le .334w^4 .
$$
若保持 $y$ 则这些导数为零。综合 (4)，两种情形均有
$$
        |D_2(gWC)|\le .56 w^4 g W .
$$
因此相对于 $g$，所有非零谐波对 $D_2$ 的总误差小于
$$
   \sum_{m\ge1} .56\cdot 3.2\,(15.7m)^{4.31} e^{-15.7m}<.041 .  \tag{5}
$$
这里 $w^{4.31}e^{-w}$ 递减，$w\ge 5\pi m\ge15.7m$。可用 $15.7^{.31}<2.37$（取 100 次幂比较），$e^{15.7}>6500000$（加至 29 次的正项级数），连续项比小于 $32/6500000$。由 (2)、(5) 合并，混合导数严格为负。
