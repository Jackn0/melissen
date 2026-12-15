# 对伸缩尺度和方向作正平均的限制

由 [PERIOD](PERIOD.md) 式 (4)、(5)，可把 [MIXTURE](MIXTURE.md) 的否定结论扩大到全部转角平均的 $SL(2,\mathbb R)$ 临界高斯核。

## 1. 结论

沿用 [MIXTURE](MIXTURE.md) 的面成本 $J_t$ 和剪切项 $\psi$。对每个顶点 $X$，采用其半角向量锥，令
$$
           \widetilde\Psi_\rho(X,f)=\mathcal P[\widetilde\phi_\rho].
$$
在 [MIXTURE 式 (1)](MIXTURE.md) 中，若改用
$$
             b(r_X)\psi(X,f)+
                     \int_1^\infty\widetilde\Psi_\rho(X,f)\,d\nu_{r_X}(\rho),
                                                                          \tag{1}
$$
仍不能为所有正圆三元组精确表示 $J_t$。这里 $b(r)\ge0$，$\nu_r$ 是任一非负 Borel 测度，允许无限总质量，只要求
$$
                    \int_1^\infty e^{-\epsilon\rho}\,d\nu_r(\rho)<\infty
                         \qquad(\epsilon>0,\ r>t).
$$
对共同任意旋转仍然成立的逐面公式，即使使用非旋转平均的、只依赖于半径的有限正测度，也在本限制内。事实上可先在物理平面上均匀旋转两倍角，半角向量同步均匀转过一个投影周期。任意固定 $SL(2,\mathbb R)$ 矩阵由奇异值分解归结为 $\operatorname{diag}(\sqrt\rho,1/\sqrt\rho)$ 作用于均匀转角。若同时用变换后的角度作角项，则其平均也恰是原角度，因定向角映射的导数有周期 $\pi$ 且每个周期积分为 $\pi$。交换积分合法，单次变换的本原权非负且总和至多 $1/2$，由 [SHORT](SHORT.md) 可见。此段不包含直接在旋转前使用无限质量、不能交换积分的例子。

## 2. 两个探测面

仍取 $(R,r,r)$ 及 $r=2t,4t$。有限圆处的角锥趋向标准正方格第一八分平面，故每个固定 $\rho$ 下的极限为零。理由是径向权保持正方格的旋转与反射对称性，各方向总量等于 $1/2$，四个投影扇区计入半边权后相等。此极限可以移入积分。确实对 $a$ 落在正数紧区间，[PERIOD 式 (3)](PERIOD.md) 的 $|f_{a,t}'(u)|$ 在无穷端有一致高斯衰减，在 0 端为 $O(u)$，与 $t$ 无关。式 (5) 给出 $C e^{-\epsilon\rho}$ 的一致上界，且连同参数连续。有限圆处的剪切项也趋零。

写大圆处的两个基向量长度平方都是 $A=1+R/r$，则 $c=\sqrt{A^2-1}$，$\alpha=\arcsin(1/A)$。以 $P_\rho^\ast(A)$ 表示这时的 $\widetilde\Psi_\rho$。第二个探测面将 $A$ 换为 $A'=(A+1)/2$。我们将证
$$
       P_\rho^\ast(A)>0,\qquad
       P_\rho^\ast(A')\le(2+o(1))P_\rho^\ast(A)                            \tag{2}
$$
在 $A\to\infty$ 时对所有 $\rho\ge1$ 一致。于是仍与 [MIXTURE 式 (2)](MIXTURE.md) 的严格反向比值矛盾。

## 3. $\rho/A$ 有界

先证若 $\rho/A\to k\in[0,\infty)$，则
$$
                A P_\rho^\ast(A)\ \longrightarrow\ h_1(k)/\pi,          \tag{3}
$$
其中 $h_1(0)$ 取连续延拓 $1/2$。将非负整数点按 $l=m+n\ge1$ 分层，轴上取半权，每层等效点数为 $l$，且 $Q(m,n)/(Al^2)\to1$，始终在 $[1/2,1]$ 内。直接按角积分，
$$
     \widetilde\phi_\rho(q)=\frac1{\pi}
      \int_{-\pi/2}^{\pi/2}\phi_1((q/\rho)[1+(\rho^2-1)\sin^2\theta])\,d\theta .
$$
对 $\rho\ge2$ 用 $|\sin\theta|\ge2|\theta|/\pi$ 及 $|\phi_1(v)|\le C e^{-\pi v/2}$，得
$$
       |\widetilde\phi_\rho(q)|
          \le C(q\rho)^{-1/2}e^{-\pi q/(2\rho)}.
$$
这在 $k=0$ 时使乘 $A$ 后的全锥和趋零，$\rho\le2$ 时也可直接用指数界。若 $0<k<\infty$，则 $\rho\to\infty$，每个固定项令 $x=q/\rho\to l^2/k$，将角度放大 $\rho$ 倍得
$$
    \rho\widetilde\phi_\rho(q)\longrightarrow
       \frac1\pi\int_\mathbb R\phi_1((l^2/k)(1+y^2))\,dy
          = \frac{2l}{\sqrt k}e^{-\pi l^2/k}.
$$
高斯上界保证可逐层取极限。故 (3) 左侧的极限为
$1/(2\pi)-2k^{-3/2}\sum_{l\ge1}l^2e^{-\pi l^2/k}$，由 [SHORT 式 (3)](SHORT.md) 正好得到所示值。$h_1$ 严格正且递减，所以两次探测的比值趋于 $2h_1(2k)/h_1(k)\le2$。

## 4. $\rho/A\to\infty$

这里原始锥和与角度项相消到指数精度，改用 [PERIOD 式 (5)](PERIOD.md)。令 $\delta=1-c/A\sim1/(2A^2)$，则
$$
 f(u)=f_{A,c/A}(u)=-\sum_{n,d\ge1}\sin(2\pi nd\delta)\,
                    e^{-\pi(n^2 z+d^2/z)/A},
       \qquad u=\sqrt z-1/\sqrt z .
$$
积分中只用 $z\ge\rho$。写 $v=z/A\to\infty$、$\lambda=\pi/(A z)$，则
$$
 \frac{df}{dz}=\frac{\pi}{A}\sum_{n\ge1}e^{-\pi n^2 v}
       \sum_{d\ge1}\left(n^2-\frac{d^2}{z^2}\right)
                   e^{-\lambda d^2}\sin(2\pi nd\delta).                 \tag{4}
$$
需要以下一元估计，$\lambda,\delta>0$ 同时趋零时一致成立，
$$
 S(\lambda,\delta)=\sum_{d\ge1}e^{-\lambda d^2}\sin(2\pi d\delta)
               \asymp \min(\delta/\lambda,\,1/\delta)>0 .              \tag{5}
$$
这里的双向可比常数为绝对正数。

若 $\delta/\sqrt\lambda$ 趋于零，用 $|\sin x-x|\le|x|^3/6$，$\sum d e^{-\lambda d^2}\sim1/(2\lambda)$，$\sum d^3e^{-\lambda d^2}=O(\lambda^{-2})$，得 $S\sim\pi\delta/\lambda$。若趋于有限正值 $b$，Riemann 和给 $\sqrt\lambda S\to\int_0^\infty e^{-x^2}\sin(2\pi b x)\,dx=D(\pi b)>0$。若趋于无穷，令 $q=e^{2\pi i\delta}$，$a_j=e^{-\lambda j^2}$。两次作差得
$$
 (1-q)^2\sum_{j\ge0}a_j q^j
     =(1-q)+(a_1-a_0)q+\sum_{j\ge2}(a_j-2a_{j-1}+a_{j-2})q^j .
$$
后两项总绝对值为 $O(\sqrt\lambda)$，因二阶差分绝对值之和由 $e^{-\lambda x^2}$ 在正半轴的二阶导数绝对积分的两倍控制。因此
$S=\tfrac12\cot(\pi\delta)+O(\sqrt\lambda/\delta^2)\sim1/(2\pi\delta)$。任取序列总有以上三类之一的收敛子列，故 (5) 一致成立。

对 (4) 中的全部求和，先用 $|\sin x|\le\min(1,|x|)$，对 $j=0,1$ 有
$$
  \sum_{d\ge1}d^{2j}e^{-\lambda d^2}|\sin(2\pi nd\delta)|
   \le C\lambda^{-j}\min(n\delta/\lambda,\lambda^{-1/2})
   \le C'\lambda^{-j}(n+\sqrt v) S(\lambda,\delta).
$$
第二步在 $\delta\le\sqrt\lambda$ 时取第一上界，反向时用 $\delta/\sqrt\lambda=O(\sqrt v/A)$。又有 $(\lambda z^2)^{-1}=1/(\pi v)$，故 $n=1$ 行的 $d^2/z^2$ 修正相对于该行的正主项趋于零，$n\ge2$ 行全部被 $e^{-\pi (n^2-1)v}$ 的额外衰减控制，求和后也为相对小量。得到
$$
          \frac{df}{dz}
             =(1+o(1))\frac{\pi}{A}e^{-\pi z/A}S(\lambda,\delta)>0
$$
在 $z\ge\rho$ 上一致。换成 $A'$ 后，$\lambda$ 和 $\delta$ 分别乘趋于 2 和 4 的因子，故 (5) 给出的可比量之比有统一上界。对同一 $z$，第二个导数与第一个导数的比值因此至多
$C e^{-\pi z(1/A'-1/A)}=o(1)$。换回 $u$ 的导数时正因子相同，[PERIOD 式 (5)](PERIOD.md) 的积分区间和正核相同，前系数之比有界。两个端点相同，故 $P_\rho^\ast(A)>0$ 且 $P_\rho^\ast(A')/P_\rho^\ast(A)\to0$。

结合第 3 节，若 (2) 的一致结论不成立，取反例序列再选取 $\rho/A$ 有有限极限或趋于无穷的子列，均矛盾。由此证明第 1 节。

这个结果排除的是每个顶点只看其半径、对全部形状要求相同面恒等式的定价。按外形或位置改变的系数、边之间的补偿和只针对一个给定外面的比较仍有可能。
