# 从四圆分类到三相切空隙的精确前段

**本组未得到任意直边三角形、任意圆数的全局最优证明或严格反例。** 这里汇总本组稿件及交叉审查。四圆有可单独复算的全角域证明。对任意圆数，最强的精确结构结论适用于三个两两相切障碍围成的有界空隙。它在高圆数密度下给出前固定正比例的贪心圆，余下部分仍须比较。全项目结论以本轮根目录的 `REPORT.md` 为准。

记 T 为直边三角形，W 为两墙与同时相切的端盘围出的顶角侧空隙，L 为三个两两相切的外圆围出的有界空隙，允许一圆换为直墙。$R$ 为给定域 $D$ 的最大可放半径，$L_0=|D|/R^2$。半径平方和乘 $\pi$ 即圆面积和，$U_N$ 记未覆盖面积除以 $\pi$。$g_i$ 为贪心的第 $i$ 枚半径。阈值收益为 $V_t=\sum(r_i^2-t^2)_+$，只保留严格大于 $t$ 的半径。全前缀比较与所有正阈值比较的等价见[阈值归约](../theory/THRESHOLD.md)。

## 1. 四圆及有限图证据

令 $t\ge u\ge w$ 是三个 $\tan((\pi-A_i)/4)$ 的排序，$A_i$ 为三角形内角。任意四圆的最大总面积为
$$
 \pi R^2\left[1+t^4+\max\{u^4+w^4,\ u^4+t^8,\ t^8+t^{12}\}\right].
$$

* [四圆证明](FOUR.md) 给出至少一个全局最优解的满接触归约、指定外面、三度点剥离、并列处的四项比较和剩余五类的严格上界。[图枚举](verify_graphs.py) 直接遍历 18,564 个补边集和对应三角面集，得到 1,632 个全标号面集。对三面墙固定标号后共 68 图，其中 55 个递归图，非递归图数按八面体顶角、侧边、中心装饰及 W、P 依次为 3、3、1、3、3。[有理区间程序](verify_bounds.py) 的三类计算共通过 1,359 个有效闭盒。见[图日志](verify_graphs.txt)、[区间日志](verify_bounds.txt)、[独立审查](../review/REVIEW.md)。
* [五圆局部替换](GAPS.md) 处理有真分离环的情形。[装饰检查](DECORATIONS.md) 最多到 20 圆，仅覆盖八面体或五角双锥核心加任意递归装饰。[空隙定根检查](SECTORS.md) 对每类 L 和 W 的 38,291 个有序根图完成核心大小 $3\le m\le10$、含装饰的新增总数 $m\le n\le12$ 的比较。任意布局可对最深非递归核心做同圆数替换，因此 L、W 各自得到 $n\le10$ 的全局结论。[独立审查](../review/TEN.md) 核对其如何与 T 的根检查衔接。
* 更高的 T 全角域证明另需项目的根图证书。见[第十三圆](../atlas/THIRTEEN.md)及其[审查](../review/THIRTEEN.md)。保留的 `core3.jsonl.gz` 到 `core13.jsonl.gz` 是公用图输入，图计数本身不判定最优性。

## 2. 对任意圆数成立的比较

* [共同边界](BOUNDARY.md) 和 [锥内比较](CONE.md) 处理 T、W、L 中全部内盘都贴同一个预先指定的外障碍。此时应把完整贪心树中贴该障碍的盘单独排序，取前 $N$ 项即达到受限最优。普通无约束贪心的面积至少同样大。见[独立短证](../review/BOUNDARY.md)与[锥内审查](../search/CONE_REVIEW.md)。
* [周长平方对偶](DUAL.md) 给 T 的真实最大半径平方和 $M_N$ 与凸划分极值 $B_N$ 之间的恒等式 $M_N B_N=4|T|^2$。$B_N$ 在 $N$ 个正面积凸多边形的全部划分中使各格周长的平方和最小，公共边在两格各计一次。见[逆向审查](../review/DUAL.md)、[另一方向的独立路线](../theory/REVERSE.md)。要利用对偶解决猜想，仍须对每个划分证明 $\sum p_i^2\ge4|T|^2/\sum_{i\le N} g_i^2$。
* [宏观接触间隔](OPT_GAP.md) 给固定形状范围内正阈值最优者的大盘分离。它使用[实际条带成本](OPT_STRIP.md)替代早期版本中依赖贪心的假设。大盘靠近墙时该结论排除任意小的非零间隙，但没有迫使某个盘靠近内切圆。见[独立审查](../search/OPT_REVIEW.md)。

## 3. 空白指数和极限系数

以下链条标注先后依赖，以免把后来得到的指数等号用于它本身的证明。

1. [实际条带](OPT_STRIP.md)、[最优指数存在](OPT_EXPONENT.md) 与[反向准乘](../search/REVERSE.md) 先得到真实最优指数 $\delta$。[逐项半径与正则性](OPT_REGULAR.md)、[贪心测度](AP_MEASURE.md) 和[全形状阶估计](UNIFORM.md) 分别处理最优者与贪心，不预设 $\delta=d_A$。
2. [常返形状](SPIRAL.md) 把指数等号归约到临界测度比较。[远程混合导](FAR_AB.md)、[通量](WRONSKIAN.md) 与主组的[有序距离公式](../chamber/DISTANCE.md)、[区间证书及汇总](../chamber/THEOREM.md) 给出 $\delta=d=d_A$。于是任意 T、W、L 的最优与贪心空白都满足
$$
 U_N^*\asymp U_N^G\asymp |D|(1+N/L_0)^{1-2/d}.
$$
   常数与角度无关。这是同阶估计。见[解析复核](../review/WRONSKIAN.md)和[远程复核](../search/FAR_AB_REVIEW.md)。
3. [统一计数](UNIFORM_COUNT.md)、[有限违例传播](UNIFORM_TRANSFER.md)、[更新方程](OPT_RENEW.md)、[切向极限](TANGENT.md) 和[退化形状](THIN_LIMIT.md) 给出共同常数 $0<q\le\Gamma$。当 $N/L_0\to\infty$，所有 L、半角趋于 $0$ 或 $\pi/2$ 的 W、最小角趋于零的 T 满足 $U_N^G/U_N^*\to(\Gamma/q)^{2/d}$。见[计数复核](../review/UNIFORM_TRANSFER.md)和[切向极限复核](../search/TANGENT_REVIEW.md)。固定 T 的一般公式还含临界测度最小值因子，见[恢复定理](../chamber/RECOVERY.md)与[独立审查](../review/RECOVERY.md)。
4. [固定根](FIXED_ROOT.md) 进一步排除 L 中大小有界的非平凡不可分根在充分小相对阈值下配任意贪心后代。所需阈值可依赖根大小上界。见[审查](../search/FIXED_REVIEW.md)。

## 4. 正比例精确前段及缺口

[接触间隔](EXACT_FIRST.md) 与[统一精确前段第 9 节](STRIP_FIRST.md) 给出绝对常数 $A,C>1$ 和 $0<\beta<1$。在任一 L 的任一固定圆数最优布局中，令 $d_N$ 为剩余可加的最大半径。则半径至少 $A d_N$ 的全部贪心盘精确出现，且无其他这么大的盘。若 $N/L_0\ge C$，这包含前 $\lfloor\beta N\rfloor$ 项及该半径全部并列，圆心和半径均准确相同。阈值版把 $d_N$ 换成 $t$，当 $t/R\le1/C$ 时得到前 $\lfloor\beta n_t\rfloor$ 项及并列，$n_t$ 是所取有效盘数。见[独立复核](../search/FIRST_REVIEW.md)。[小角 W](../search/W_SHARP.md) 也有这一结论，见[本组审查](../review/W_SHARP.md)。这些常数未给有效数值，不适用于一般 T。

[有限窗口条件归约](FINITE_GATE.md) 剩下两项条带严格收益差，涉及无近单位盘窗口和异于贪心的有限双端封口。它们仍是辅助假设。另在 $q=\Gamma$ 下，两侧一墙极点的插值把极瘦 L、$N/L_0$ 有界时的可能超额限制在 $O(1/\ell)$，其中外圆最大曲率归一到 1，另两曲率之和为 $\ell^{-2}$。见[独立复核](../search/FINITE_GATE_REVIEW.md)。上界趋零仍允许存在严格正差。

[主组归约](../chamber/REDUCTION.md) 说明 $q=\Gamma$ 等价于一墙两互切单位圆空隙的全前缀最优性。这个等号尚未确定。即使解决它，仍须排除 W 缺首盘以及 T 缺内切圆时的严格优势。相关局部证书的局限见[单环障碍](CORNER_LIMIT.md)与[审查](../review/CORNER_LIMIT.md)。

## 5. 复算

在本目录用 Python 3.9 或更新版本运行。第三条还要求支持未定义行为检查的 Clang C++17 编译器。

~~~sh
python3 -B verify_graphs.py
python3 -B verify_bounds.py
python3 -B final_replay.py
~~~

[最后一次复算](final_replay.log) 将 18 组 Python 输出和三组 C++ 装饰输出与原日志逐字节比较，全部一致。另解压校验 25 个压缩输入，记录原始字节数、换行数与 SHA-256。完整图和角度证书的重新生成另见 [SECTORS 第 6 节](SECTORS.md)。压缩完整性检查不替代数学验证。早期未选用参数及试验脚本在[探索存档](exploratory/README.md)，正式命题不依赖该目录。研究时间和各次审稿见[日志](STATUS.md)。
