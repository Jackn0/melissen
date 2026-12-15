# 高斯锥差的精确逐边 Fourier 公式

本稿把 [SHORT](SHORT.md) 中的高斯锥差写成两条有向边各自的奇周期函数。除了 $h_s$ 的一维族，还计算**先做任意固定伸缩、再对方向平均**的权。后者的式 (5) 只需积分指数衰减的双重和。应用见 [SL_MIXTURE](SL_MIXTURE.md)。

## 1. 公式

取平面幺模基 $v,w$，$\det(v,w)=1$，$A=|v|^2,\ B=|w|^2,\ c=v\cdot w$。令 $v$ 逆时针转到 $w$ 的夹角为 $\alpha\in(0,\pi)$。在圆填充的内点扇区中这正是半角。记 $Q(m,n)=|mv+nw|^2$。对足够衰减的径向函数 $F(q)$ 定义
$$
          \mathcal P[F]=\frac{\alpha}{2\pi}-\sum_{m,n\ge0}'F(Q(m,n)).
$$
撇号指原点不计、两条坐标轴取半权。$F=\phi_s$ 时，合并同一射线上的整数倍，恰为 [MIXTURE](MIXTURE.md) 的 $\Psi_s$。

令 $D(x)=e^{-x^2}\int_0^x e^{u^2}\,du$。对于 $s>1$，
$$
                 \mathcal P[\phi_s]=P_s(A,c/A)+P_s(B,c/B),              \tag{1}
$$
$$
 P_s(a,t)=-\frac{2\sqrt s}{\sqrt{\pi a}(s-1)}
       \sum_{n,d\ge1} e^{-2\pi nd/a}\sin(2\pi ndt)\,
                  D\left(\sqrt{\pi/a}(n\sqrt s-d/\sqrt s)\right).        \tag{2}
$$
$s=1$ 取极限。分子在 1 时交换 $n,d$ 即知为零，可逐项对分子求导。对一个圆点 $X$，若邻点为 $Y,Z$，曲率为 $k_X,k_Y,k_Z$，则 $a=(k_X+k_Y)/k_X$，$t=\sqrt{k_Xk_Y+k_Yk_Z+k_Zk_X}/(k_X+k_Y)$。这就是 [逐边周期分解](../../search/H_COCYCLE.md) 的同一参数。

再取 $\rho\ge1$，定义
$$
 \widetilde\phi_\rho(q)=\frac1{2\pi}\int_0^{2\pi}
           \phi_1(q(\rho\cos^2\theta+\rho^{-1}\sin^2\theta))\,d\theta,
 \qquad R(\rho)=\sqrt\rho-1/\sqrt\rho .
$$
对实数 $u$，令 $z>0$ 是 $u=\sqrt z-1/\sqrt z$ 的解。设
$$
     f_{a,t}(u)=\sum_{n,d\ge1}
             \sin(2\pi ndt)\exp[-\pi(n^2 z+d^2/z)/a].                  \tag{3}
$$
交换 $n,d$ 给 $f(-u)=f(u)$。则
$$
       \mathcal P[\widetilde\phi_\rho]
             =\widetilde P_\rho(A,c/A)+\widetilde P_\rho(B,c/B),         \tag{4}
$$
$$
 \boxed{\quad \widetilde P_\rho(a,t)=
       \frac{2}{\pi\sqrt a}\int_{R(\rho)}^\infty
           \frac{f_{a,t}'(u)}{\sqrt{u^2-R(\rho)^2}}\,du .\quad}         \tag{5}
$$

## 2. 一次 Poisson 展开

令 $C$ 为 $v,w$ 之间的闭锥，其指示函数在边界射线上取 $1/2$、原点取 $\alpha/(2\pi)$。设
$$
      \Gamma(h)=\sum_{m,n\ge0}' e^{-\pi h Q(m,n)},\qquad
      g(x)=1_C(x)e^{-\pi |x|^2}.
$$
对偶格就是原格 $\Lambda$ 旋转直角 $J$，所以
$$
 \Gamma(1/s)+\alpha/(2\pi)
       =s\lim_{\epsilon\downarrow0}\sum_{y\in\Lambda}
            e^{-\pi\epsilon|y|^2}\Re\widehat g(\sqrt s\, Jy).            \tag{6}
$$
Fourier 核为 $e^{-2\pi i x\cdot\xi}$。具体地，把 $g(\cdot/\sqrt s)$ 与总质量 1 的高斯 $\epsilon^{-1}e^{-\pi|\cdot|^2/\epsilon}$ 卷积，先按格平移求和，再展开基本平行四边形上的绝对收敛 Fourier 级数并在原点取值。令 $\epsilon$ 下降到 0，原函数边界与原点上得到上述角权，格点和的尾项由完整高斯的卷积控制。

固定非零 $y$，沿角 $\theta$ 的单位向量记为 $e_\theta$。记 $X=y\cdot e_\theta,\ Y=\det(y,e_\theta)$。写 $a_0=\pi s$。先对径向积分，用
$$
     \int_0^\infty e^{-r^2}\sin(2tr)\,dr=D(t)
$$
（对 $t$ 求导并分部积分，初值 0），得
$$
  2\pi\Re\widehat g(\sqrt s\,Jy)=
         \int_{\arg v}^{\arg w}\left[1-2a_0Y^2
             \int_0^1 e^{-a_0Y^2(1-u^2)}\,du\right]d\theta .
$$
定义
$$
 K_\theta(y)= XY\int_0^1\frac{e^{-a_0Y^2(1-u^2)}}{X^2+u^2Y^2}\,du
             -\frac{\pi}{2}\operatorname{sgn}(XY)e^{-a_0|y|^2},
$$
其中 $XY=0$ 时置零。在 $XY\ne0$ 上，其对 $\theta$ 的导数正好是方括号内的量。确实 $X'=-Y,Y'=X$，对第一被积函数求导后等于
$$
 \partial_u\left[\frac{|y|^2 u}{X^2+u^2Y^2}e^{-a_0Y^2(1-u^2)}\right]
          -2a_0Y^2 e^{-a_0Y^2(1-u^2)} .
$$
在 $X=0$ 处，第一项的两侧极限由把指数换成其 $u=0$ 的值计算，正好消去符号项。在 $Y=0$ 处，$K_\theta$ 有跳跃 $-\pi e^{-a_0|y|^2}$，取左右值均数。于是
$$
 2\pi\Re\widehat g(\sqrt s\,Jy)=K_{\arg w}(y)-K_{\arg v}(y)
                +\pi e^{-a_0|y|^2}[1_C(y)+1_C(-y)] .
$$
把上式代入 (6)，利用
$(s-1)\mathcal P[\phi_s]=(s-1)\alpha/(2\pi)-\Gamma(1/s)+s\Gamma(s)$，得
$$
 (s-1)\mathcal P[\phi_s]=\frac{s}{2\pi}
  \lim_{\epsilon\downarrow0}\sum_{0\ne y\in\Lambda}
        e^{-\pi\epsilon |y|^2}[K_{\arg v}(y)-K_{\arg w}(y)].              \tag{7}
$$

## 3. 逐边计算 Fourier 系数

在 $v$ 端取 $a=A,\ t=c/A$。对 $y=mv+nw$ 有 $X=\sqrt a(m+nt),\ Y=-n/\sqrt a$。另一端交换 $v,w$ 后 $Y$ 的符号相反，与 (7) 中的负号抵消。取 $n>0$ 并将相反向量一起计入。定义 $b=n/a$ 和奇函数
$$
 H_n(x)= xb\int_0^1
           \frac{e^{-\pi s n b(1-u^2)}}{x^2+b^2u^2}\,du
              -\frac\pi2\operatorname{sgn}(x)e^{-\pi s(n b+a x^2)},
        \qquad H_n(0)=0 .
$$
该函数在零点连续。一个端点贡献为
$$
            -\frac{s}{\pi(s-1)}
              \sum_{n\ge1}\sum_{m\in\mathbb Z} H_n(m+nt),               \tag{8}
$$
内层和按正负配对。

说明去除 (7) 的高斯因子合法。对固定 $a,s$，$H_n$ 在正半轴上总变差和上确界均为 $O(n^{-2})$。在第一项积分的 $u\ge1/2$ 部分，核 $xb/(x^2+b^2u^2)$ 的正半轴变差为 $1/u$，而该段的指数积分为 $O(n^{-2})$。在 $u\le1/2$ 部分，把指数的零点值单列，核的积分为 $\arctan(b/(2x))$，该项有指数小的变差。其余部分的指数差不超过 $C n^2 u^2 e^{-c_0 n^2}$，抵消了 $1/u$。第二项直接成立。乘 $e^{-\pi\epsilon (n b+a x^2)}$ 后这些界仍一致。奇函数按正负配对后，平移整数和由总变差的常数倍控制，因为正点和反射后的负点两序列在正半轴交错。故可对 $n$ 取支配收敛。固定 $n$ 时，正半轴 $[M,\infty)$ 的变差一致为 $O_n(1/M)$，只需取 $M>b$，此时正核及其高斯乘积均单调。因此逐行极限和周期化都成立，给 (8)。

第 $d\ge1$ 个正弦系数为 $2\int_\mathbb R H_n(x)\sin(2\pi d x)\,dx$。用
$$
   \int_{\mathbb R}\frac{x\sin(2\pi d x)}{x^2+\lambda^2}\,dx
                     =\pi e^{-2\pi d\lambda}\quad(\lambda>0)
$$
可由上半平面的半圆积分得到，圆弧趋零由 $\sin\theta\ge2\theta/\pi$ 在 $[0,\pi/2]$ 上保证。与 $u$ 的积分交换时，原点邻域有正弦因子，远处用 $x>b$ 时振荡积分的单调尾界。故第一项的系数为
$$
    2\pi b e^{-\pi s n b}\int_0^1
                    e^{\pi s n b u^2-2\pi d b u}\,du .
$$
第二项用第 2 节的 $D$ 积分公式，恰为同一式把积分上端换为 $d/(sn)$ 再取负。作差并配方，得到
$$
    \frac{2\pi}{\sqrt{\pi s a}}\,e^{-2\pi nd/a}
                        D(\sqrt{\pi/a}(n\sqrt s-d/\sqrt s)).
$$
由于 $D$ 有界，这些系数对 $n,d$ 绝对可和。周期化函数连续，故 Fourier 级数处处等于原函数。代回 (8) 得 (1)、(2)。

## 4. 去掉伸缩参数的平均

先写 $x=\sqrt s-1/\sqrt s$。下列 Hilbert 积分给
$$
          x P_s(a,t)=
      -\frac1{\pi\sqrt a}\operatorname{pv}\!\int_{\mathbb R}
                     \frac{f_{a,t}(u)}{x-u}\,du .                      \tag{9}
$$
下面逐项证明，不另用谱展开。记 $p=\sqrt{\pi/a}$，
$V(z)=n\sqrt z-d/\sqrt z$。恒等式
$$
     D(p X)=\frac1{2\sqrt\pi}\operatorname{pv}\!
                    \int_{\mathbb R}\frac{e^{-p^2 v^2}}{X-v}\,dv
$$
只需令 $p=1$，平移积分变量后微分，得到 $D'=1-2X D,\ D(0)=0$。取 $X=V(s)$ 的此式减去 $X=V(1/s)$ 的此式，即左边是 (2) 中 $(n,d)$ 与 $(d,n)$ 的两个 $D$ 之和。将积分正负合并，用 $2X/(X^2-v^2)$ 取代核。固定 $v>0$，令 $z_\pm>0$ 解 $V(z_\pm)=\pm v$，故 $\sqrt{z_+z_-}=d/n$，有
$$
   \frac{V(s)}{V(s)^2-v^2}
       =\frac1n\sum_{z=z_\pm}\frac{z}{z+d/n}\frac{\sqrt s}{s-z}.
$$
减去 $1/s$ 对应式，末因子换为
$$
       \frac{\sqrt s}{s-z}-\frac{1/\sqrt s}{1/s-z}
           =\frac{(1+1/z)x}{x^2-(\sqrt z-1/\sqrt z)^2}.
$$
逐支代入 $|dV/dz|=n(1+d/(nz))/(2\sqrt z)$，再置 $u=\sqrt z-1/\sqrt z$，两支合得
$$
 D(pV(s))-D(pV(1/s))
    =\frac1{\sqrt\pi}\operatorname{pv}\!\int_{\mathbb R}
            e^{-p^2V(z)^2}\frac{x}{x^2-u^2}\,du .
$$
变换均保持单极点主值，碰到 $V(s)=0$ 等特殊参数可先避开，再由光滑高斯的主值连续性取极限。乘 $e^{-2\pi nd/a}\sin(2\pi ndt)$ 后求和，交换 $n,d$ 等同将 $u$ 换成 $-u$。利用 $f$ 为偶函数和左侧重复两次，得到 (9)。换序可由 $f$ 的局部一致一阶导数收敛及高斯尾控制。具体地，$n^2 z+d^2/z\ge2nd$，可留一半指数控制求和，另一半指数用 $z+1/z=u^2+2$ 控制远处。任意固定阶导数只多出 $u,n,d$ 的多项式增长。

写 $f=f_{a,t}$，对 $x>0$ 分部积分，
$$
 \operatorname{pv}\!\int_{\mathbb R}\frac{f(u)}{x-u}\,du
    =-\int_0^\infty f'(u)\log\left|\frac{x+u}{x-u}\right|du,\qquad
 \int_0^{\min(x,u)}\frac{r\,dr}{\sqrt{x^2-r^2}\sqrt{u^2-r^2}}
    =\frac12\log\left|\frac{x+u}{x-u}\right|.
$$
右端在 $u=x$ 的对数奇性可积。因而 (9) 等于
$$
        xP_s(a,t)=\int_0^x \widetilde P_\rho(a,t)
                       \frac{r}{\sqrt{x^2-r^2}}\,dr,\qquad r=R(\rho),
$$
其中 $\widetilde P$ 即 (5)。它在 $r=0$ 连续，因为 $f$ 为光滑偶函数，可换成变量 $\sqrt{u^2-r^2}$ 消去积分端点的平方根。另一方面 [FAMILY 第 2 节](FAMILY.md) 的伸缩平均在变量 $r$ 下密度正好是 $r/(x\sqrt{x^2-r^2})$，所以 $x\mathcal P[\phi_s]$ 是 $r\mapsto\mathcal P[\widetilde\phi_\rho]$ 的同一积分变换。该变换在连续函数上单射。置 $X=x^2,Y=r^2$，连续两次与 $(X-Y)^{-1/2}$ 在 $[0,X]$ 作卷积便得原函数积分的 $\pi$ 倍。于是 (4) 成立。
