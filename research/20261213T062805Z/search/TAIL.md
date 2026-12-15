# 跨尺度混合的尾部收缩

这里给出普通平行条带上一个精确的端点替换，便于研究 [混合阈值证明](STRIP_MIX.md) 向任意小阈值的可能推广。下面的尾部替换引理成立，但没有找到使全部不等式同时成立的通用测度。

## 1. 逐面恒等式

沿用条带证明，当前阈值归一为 1，条带宽 $2R$，$R\ge4$。面 $f$ 是三个相切圆或一墙两相切圆，$S(f)$ 是圆心物理面的面积，墙面用两足的梯形。$\alpha_i$ 为在圆心的半角除以 $\pi$，墙角取 0。$r_i$ 为各有限圆顶点半径，均在 $[1,R]$。$d_\omega$ 为面内所有贪心圆的半径。对任意 $s\ge1$ 有
$$
 G_s(f)=H_s(f)-\sum_i\alpha_i(s^2-r_i^2)_+
 = S(f)/\pi-\sum_i\alpha_i(r_i^2-s^2)_+-\sum_\omega(d_\omega^2-s^2)_+.
$$
第一步由 $\sum_i\alpha_i=1/2$。这里封口圆也可计入半径修正，因为在 $s\le R$ 该项为零。第二式还给出
$$
 \int_T^\infty G_s(f)\frac{ds}{s^2}
    =\frac1T\left[S(f)/\pi-\sum_i\alpha_i(r_i-T)_+^2-
           \sum_\omega(d_\omega-T)_+^2\right], \qquad T\ge1.
$$
对 $s>R$ 只用其作局部恒等式，最终归约不再使用这样大的阈值。

## 2. 尾部替换引理

设 $\gamma$ 是 $[1,\infty)$ 上任一非负有限测度，$q=R/4$。保留它在 $[1,q)$ 上的部分，并把 $[q,\infty)$ 上的全部质量改成 $q$ 处单个原子
$$
        w=\int_{[q,\infty)}\frac{(R^2-s^2)_+}{R^2-q^2}\,d\gamma(s).
$$
记替换后的测度为 $\gamma'$，总质量减少 $D\ge0$。令 $J(f)=G_1(f)-\int G_s(f)d\gamma(s)$，相应 $J'$ 用 $\gamma'$。则
$$
 J'(f)=J(f)+D S(f)/\pi+\sum_i\alpha_i P(r_i),\qquad
 P(r)=w(r^2-q^2)_+-\int_{[q,\infty)}(r^2-s^2)_+d\gamma(s)\ge0.
$$
事实上各 $d_\omega\le R/4$，由两枚半径至多 $R$ 的相切圆及一墙给出。故在尾部区间 $d_\omega$ 的正部均为零。对 $u\in[q^2,R^2]$，函数 $(u-s^2)_+$ 由端点连线从上控制，即得 $P\ge0$。在 $r=R$ 及 $r\le q$ 时 $P(r)=0$。特别是在标准墙面 $f_R=(\infty,R,R)$（此处写的是半径），
$$
       J'(f_R)=J(f_R)+2R^2 D/\pi.
$$

若要求局部混合比较以 $J'(f_R)$ 为周期目标，可把精确释放的项 $D S/\pi$ 分给物理面积，剩余墙长费用系数直接取 $J(f_R)/R$。例如原尾部 $d\gamma=c\,ds/s^2$ 时，
$$
           w=\frac{12c}{5R},\quad D=\frac{8c}{5R},\qquad
 P(r)=\frac{12c}{5R}(r^2-q^2)_+-\frac c q(r-q)_+^2.
$$
取 $c\approx0.66$ 对应面积系数约 $0.336/R$，与下节浮点优化的数量级相符。

## 3. 数值探索与失败处

[采样程序](scale_lp.py) 用 [树计数](scale_lp.cpp) 枚举每个面全部有正收益地址，并将混合原子与角项一起作线性规划。角权重取非减函数，于是三圆面只须检验最大圆赋 0，其余各 $1/4$。判据如 [条带稿](STRIP_MIX.md) 式 (2)，要求余量大于 $c_0\min(r_i)^{0.2}$，墙面还乘 $1-(r_1+r_2)/(2R)$。下面三条命令可在有 NumPy、SciPy 的 macOS Python 环境重放，第三条用 [尾部拟合](scale_tail.py)。

~~~sh
c++ -std=c++17 -O3 -dynamiclib scale_lp.cpp -o scale_native.so
python3 -B scale_lp.py 128 512 2048 8192 32768
python3 -B scale_tail.py 512 2048 8192 32768
~~~

[加密采样](scale_dense.log) 改用 `data(R,n=48,nk=160)`。在 $R=32768$、62 个半径值、177 个阈值的样本上，非减角函数得到 $c_0\approx0.019$。要求原测度从某个固定截点开始精确等于 $c\,ds/s^2$ 则困难得多。在 $R=32768$ 即使从 768 开始强制该尾部，使用有限角项基时也没能得到正余量，见 [探索日志](scale_tail.log)。两边均只代表特定离散化的数值现象，没有排除其他尾部构造，也没有证明无限条带的全部阈值结论。
