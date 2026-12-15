# 反例搜索、局部比较与极限定理

这里收录本轮中一个研究组的推导、程序和交叉审稿。[分时记录](STATUS.md) 保留探索顺序，较早记录中的待办和猜测以正式文稿为准。本组未找到 Melissen 猜想的严格反例，也未证明全部三角形、全部圆数的全局最优性。

以下 T 指原三角形，W 指两墙和同切两墙的端盘所夹的顶角域，L 指三个外障碍两两相切的有界空隙，允许其中一条为直墙。$G$ 为完整贪心盘族，$g_N$ 为其中第 $N$ 大半径。$R$ 为所在域首盘半径。正部收益为 $V_t(P)=\sum_{B\in P}(r_B^2-t^2)_+$。若对同一容器的全部 $t>0$ 证明收益支配，则由 $\sum_{i=1}^N r_i^2=\min_{t\ge0}(V_t(P)+Nt^2)$ 推出全部前缀比较，这里半径按非增次序排列。

## 一、结论及适用范围

| 主题 | 本组证据 | 已核实的范围 |
|---|---|---|
| 有限前缀 | [五分之一](TFIFTH.md)、[六分之一](SIXTH_CORE.md)、[八分之一](EIGHTH_CORE.md) | 小核心证书与 [大根](../apex/EIGHTH.md) 合用给出 $g_N/R\ge1/8$ 的 T 前缀全局最优，W 在 $t\ge R_{\rm cap}/8$ 有阈值支配，此处 $R_{\rm cap}$ 为 W 的外端盘半径。另见 [八分之一审稿](../review/EIGHTH.md)。|
| 局部最优 | [三墙接触符号](T_SIGN.md)、[全前缀总审查](../review/SIGN_REVIEW.md) | 合用 L、W 接触结论，得任意 T、N 及任意并列选择的严格局部最优。邻域大小依赖实例。|
| 三圆非递归核心 | [L](OCTA_ALL.md)、[W](W_ALL.md)、[T](TRI_ALL.md)、[嵌套强比较](OCTA_STRONG.md) | 八面体核心加纯贪心后代满足全阈值比较。强比较允许有限次所列嵌套及删项。另见 [独立审稿](../review/W_STRONG.md)。|
| 更多根图 | [一致双锥](UNIFORM_BIPYRAMID.md)、[双墙](WEDGE_BIPYRAMID.md)、[三墙](TRIANGLE_BIPYRAMID.md)、[环带](RING_BLOCKS.md)、[交叉链](CROSS_LOW.md) | 覆盖特定大阶双锥族或足够低阈值的贴壁链。若只给门槛存在性，不能用来填补小阶与大阶间的数值区间。见 [双锥审稿](../review/BIPYRAMID.md)、[交叉链审稿](../review/CROSS_REVIEW.md)。|
| L 与平行条带 | [小根凸性](ARC_CONVEX.md)、[混合阈值](L128.md)、[条带归约](STRIP_MIX.md) | 所有 L，若最大有限**外障碍**半径为 $R_0$，则 $t\ge R_0/128$ 有收益支配。$R_0$ 与首盘半径 $R$ 区别重要。另见 [独立审稿](../review/L128_REVIEW.md)。|
| 顶角精确前段 | [小开角 W](W_SHARP.md)、[审稿](../review/W_SHARP.md) | 存在绝对角度和密度门槛，使小开角 W 的任意最优者在 $NR^2/\operatorname{area}(W)$ 足够大或 $t/R$ 足够小时精确含前固定正比例的贪心盘，含并列。还给出此类 W 的最小临界 Hausdorff 测度。常数未数值化。|
| 临界指数 | [条带反向估计](REVERSE.md)、[临界内容](CONTENT.md)、[复核](../review/STRIP_REVERSE.md) | 条带成本同阶乘法与最小维数、统一幂律的桥梁。由 [双曲比较](../chamber/THEOREM.md) 等确定其指数为阿波罗指数 $d_A$。|
| 双曲偏导 | [临界参数](HYPER_SIGN.md)、[至二](HS.md)、[二以上](HS_EXT.md) | 本组负责涉及第三坐标的导数，结合其他组的距离截断和另两项导数，用于 L 上的 [临界 Hausdorff 测度唯一最小](../chamber/SHARP_H.md)、[$d_A<s<2$ 的幂和](../chamber/MOMENT.md)、[高于二至 11/5 的幂和](../review/cusp/BEYOND_CERT.md)。|
| 熵 | [严格熵比较](ENTROPY.md)、[独立审稿](../review/ENTROPY.md) | 任意 L 中，贪心在全部全测度填充里唯一最小化面积份额的 Shannon 熵。无需某个低于 2 的半径幂和有限。|

上述有限前缀、局部最优和无穷盘族比较的量词不同。特别是连续一段指数的幂和不等式，未能直接反演成每个半径阈值的支配。固定正比例的精确前段也不保证全部后段。通往一般结论的不足见 [传播归约复核](../review/REDUCTION.md) 和 [有限窗口复核](FINITE_GATE_REVIEW.md)。

## 二、重放与完整性

在本目录使用 Python 3.9 或更新版本、支持有符号 128 位整数的 Clang C++17。保持断言启用。以下命令不需要已编译二进制，第二条会在临时目录编译，运行完毕自动删除。两条都要保留本次运行目录中其余各组的相对路径和原始参数表。

~~~sh
python3 -B audit.py
python3 -B audit.py --check-build --derivatives --support
~~~

[检查程序](audit.py) 的默认模式逐项检查本组 Markdown 相对链接、Python 语法、三份搜索统计、两档小核心图数、部分整数树叶数、三套解析余项常数以及 358 段权重表的首尾接续和 SHA-256。复核日志中的摘要与正式日志逐段比对。带选项时另外作所有 C++ 翻译单元的语法核验，并以 UBSan 及有符号整数溢出检查重放临界表、258 段和 100 段的混合导数符号，逐行比较含摘要的结果。附加选项 --support 还重放三角形乘子、近乎平角的 10,000 项、两项有理端点、贴墙交叉链积分及五套样条积分等。见 [本次核验记录](audit.log)。日志计数自洽只核查记录，其他定理的独立复算及证明范围详见相应审稿。

* [临界质量](MASS_REVIEW.md)、[连续参数权重](LAMBDA_REVIEW.md)、[二以上权重](BEYOND_REVIEW.md) 分别说明输入的构造及独立重建。涉及第三坐标的导数核验以 [临界记录](hp_proof.log)、[000–207](hs_first.log)、[208–257](hs_latter.log)、[扩展](hs_extended.log) 为准。独立改精度复算见 [临界](../review/HYPER_SIGN.md)、[至二](../review/HS.md)、[扩展](../review/HS_EXT.md)。
* [独立定根图检查](root_audit.py) 以 [计数公式](../four/SECTORS.md) 为前提，用截断整数级数消元重算图数。把反向外面补入每张图，检查每条有向边只出现一次、每个顶点的邻接环为一个单环、面连通及欧拉示性数为 2，得连通定向球面剖分。每边两端公共邻点恰二给无分离三角形。固定外边的顺序，按广度优先队列逐面记录对点的首次编号。给定记录可以重建每个面，队列及跳过已见面的规则由之前的记录唯一决定，故相同记录当且仅当保持外标号同构。去重后各阶 3 到 10 的数量等于公式，3 至 8 同另一路逐边换对角线结果相同。见 [计数日志](root_audit.log)。--support 还会在临时目录重建三轴下界并用原程序检查所有轴见证。
* 根图输入可由 [弧长稿](ARC.md) 的 `python3 -B arc_pre.py 3 4 5 6 7 8 9 10` 从其他组的原始压缩文件生成。各证明末尾有编译命令。动态库可按 [三墙](TFIFTH.md) 和 [顶角](SIXTH_CORE.md) 重建。历史探索脚本可能还需 NumPy、SciPy、SymPy，论文正式整数证书以各稿说明为准。
* [反例搜索记录](SEARCH.md) 单列归一化、浮点误差和修正。1,482 种不可分核心共 1,931,864,064 次前缀比较，均未有正收益。这些是浮点筛查。极近乎平角的疑似正例另经 [定向舍入](verify_wedge.py) 排除。没有通过有限搜索断言一般定理。

## 三、相关技术与审稿导航

* 早期显式下界及障碍见 [微分极值](DIFFERENTIAL.md)、[高斯格](DG.md)、[紧支撑](COMPACT.md)、[大邻圆](HEAVY.md)、[行列式锐常数 5](SHARP.md)、[成本奇周期分解](H_COCYCLE.md)、[正测度定价障碍](DUAL_GAP.md)、[复制障碍](MOBIUS_TEST.md)。后两者排除特定证明方法，未否证 Melissen 猜想。
* 本组审查的闭合与一致性见 [任意锚对](NEAR_ALL_REVIEW.md)、[近三接触](NEAR_TRIPLE_REVIEW.md)、[墙面调和流](T_GATES_REVIEW.md)、[统一阶数](UNIFORM_REVIEW.md)、[精确前段](FIRST_REVIEW.md)、[最优者极限](TANGENT_REVIEW.md)。
* 本组审查的极限、通量和测度见 [局部内容](../review/LOCAL_CONTENT.md)、[幂和](../review/MOMENT.md)、[临界唯一性](../review/SHARP_H.md)、[恢复](../review/RECOVERY.md)、[稳定性](STABILITY_REVIEW.md)。这些是数学复核或计算机辅助证明审查，未作全文形式化。
