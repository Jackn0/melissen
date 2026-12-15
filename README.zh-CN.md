# Melissen 猜想的一至十圆 Lean 证明

*Jackn0* · [English](README.md) · [独立题面](six/Independent/Statement.lean) · [证明过程](REPORT.md) · [复现步骤](REPRODUCE.md) · [更多圆的研究](research/README.md)

![随三角形形状变化的十圆最优布局、面积覆盖率和逐步半径](media/packing.gif)

**在任意非退化欧氏三角形中，每步任选一个当前能放下的最大圆。对于每个 $1\le N\le10$，所得前 $N$ 个圆的总面积都达到所有可行 $N$ 圆布局的全局最大值。**

这里的圆指圆盘。圆盘必须在三角形内，可以相切，内部不能重叠。竞争者可以同时移动所有圆，可以不放内切圆，也允许半径为零。定理保证最优面积，圆心可以不唯一。本项目尚未解决任意正整数 $N$ 的一般猜想。

据项目维护者说明，证明推导、证书构造和 Lean 形式化工作得到了 **GPT-6.3 Astra** 的协助。项目建立在 [Bence Hervay 的四圆工作](https://github.com/bence-hervay/malfatti)之上。[上游来源与授权](THIRD_PARTY.md)

[下载交互演示](https://raw.githubusercontent.com/Jackn0/melissen/main/media/Melissen.html) · [静态布局](tests/345-ten.svg) · [十圆主定理](T/Ten.lean) · [形式化审查](REVIEW.md) · [配套证书](https://github.com/Jackn0/melissen/releases/tag/melissen-through-10-lean-4.34.1)

## 结论到哪一步了

记 $R$ 为内切圆半径，$g_N$ 为第 $N$ 个贪心圆的半径。[Melissen 猜想](https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/16-47/)关心的是任何其他摆法能否取得更大的面积和。

| 范围 | 当前结论 | 核验状态 |
| --- | --- | --- |
| 任意三角形，1 至 10 圆 | 所有贪心选择都达到全局最大面积 | [Lean 4.34.1](T/Ten.lean) |
| 任意三角形，前 13 步 | 贪心半径与面积公式，并列时半径序列相同 | [Lean 已核验公式](T/FiniteValue.lean) |
| 任意三角形，11 至 13 圆 | 贪心全局最优 | [计算机辅助证明稿](research/20261213T062805Z/atlas/THIRTEEN.md) |
| $g_N\ge R/9$ | 前 $N$ 步贪心全局最优，适用圆数依三角形变化 | [计算机辅助证明稿](research/20261214_goal_3h/R36_NINTH.md) |
| $g_N\ge R/160$ | 有理输入下，理论上能用多项式时间精确构造一个最优解 | [结构归约](research/20261214_goal_3h/R31_L160.md)和[参数化算法](research/20261214_poly/REPORT.md) |

后三项仍待独立审查，尚无完整 Lean 证明。半径门槛与固定圆数是两种条件。比如三边为 3、4、5 时，只有 11 圆达到 $R/9$，十三圆结论要靠固定圆数证明。三边为 1、10、10 时，九分之一判据能覆盖到第 40 圆。[输入边长计算门槛](https://raw.githubusercontent.com/Jackn0/melissen/main/research/20261214_counts/index.html)时请将页面保存到本地再打开。

**更大圆数的两种算法。** 贪心构造在单位成本实数运算模型下需 $O(N\log N)$ 时间和 $O(N)$ 空间。若 $g_N\ge R/160$，有界模板方法另给出理论上的精确最优构造。手稿取 $B=10^{600}$，常数极大，现有程序只演示小规模实例。[401 圆](research/20261214_counts/COUNTS.md)指这一半径判据对所有形状的统一覆盖下限，不能据此断言 401 圆贪心普遍最优。详见[更大圆数的研究和复算命令](research/README.md#中文导读)。

## 先看数学命题

[IndexedPacking.certified_ten](T/Ten.lean) 的类型如下。定义见 [T/Question.lean](T/Question.lean)，独立题面只导入 Mathlib。

~~~lean
theorem certified_ten : AlwaysReachable ∧ AlwaysContinue ∧ Through 10 :=
  ⟨all_reachable,all_continue,through_ten⟩
~~~

- **可达**。每个非负整数长度都有一条只含正半径圆的贪心序列。
- **可延长**。既有贪心前缀中的所有圆心和半径都能原样保留，再选出一个正半径的最大圆。
- **最优**。对每个 $N=1,\ldots,10$，逐一量化所有贪心选择与所有可行竞争布局，比较实际面积 $\sum_i\pi r_i^2$。

[VerifyTen.lean](tests/VerifyTen.lean) 在证明依赖之外重新写出全部量词，直接用十圆定理检验类型，并追踪关键声明。见[专项核查输出](logs/verify-ten-restored.log)。

## 研究路线与源码

1. [一至四圆](six/vendor/malfatti/lean/Results) 采用 Bence Hervay 的 [malfatti 固定版本](https://github.com/bence-hervay/malfatti/tree/30eb1dcb9c8e720dace16f857a967b0f4d967ed0)。[授权及改动说明](six/licenses/NOTICE.md)和 [Apache 2.0 许可证](six/licenses/malfatti-LICENSE)随源码保留。
2. [五、六圆](six/REPORT.md) 把顶角两侧空隙纳入贪心构造。用[刚性和接触数](six/Six/ExactTrace.lean)限制竞争布局，再通过[反向圆比较](six/Six/Reverse.lean)给出面积上界。[六圆结论](six/Six/Result.lean)和[独立题面对接](six/Independent/Review.lean)提供下一阶段的基础。
3. [七至九圆](REPORT.md) 将接触图按边界顺序编号，合并重复分支。对整个连续形状域进行矩形细分，验证每类竞争者的上界。Lean 同时检查几何归约、分支覆盖、面积不等式和任意并列选择的处理。
4. [十圆排除引理](T/FirstTen.lean) 结合前九步最优性和[十圆候选界](T/Threshold10.lean)，排除含四个两两相切圆的首次反超。其余分支在 [Fast10](T/Fast10/Complete.lean) 中验证覆盖，在 [Tab10](T/Tab10/Full.lean) 中合成面积证书，最后通过[排序后的上界](T/Tab10/Sorted.lean)和[归纳步骤](T/Universal.lean)回到原题。

研究中的失败、修复与重试见[一至六圆日志](six/notes/log.md)、[七至十圆日志](notes/log.md)和[形式化审查](REVIEW.md)。六圆子目录按当时归档原样保留。其文档中“止于六圆”等表述反映早期进度。

## 验收表

Lean 4.34.1。下表按每个目标的项目模块依赖统计，相邻行共享大量模块，不能相加。上游和六圆单列于[六圆核验记录](six/REVIEW.md)。时间均为北京时间。

| 结论 | Lean 声明 | 构建完成 | 重放覆盖 | 公开证明的公理查询 |
| --- | --- | --- | ---: | ---: |
| 1–7 | [certified_seven](T/Seven.lean) | [12 月 14 日 21:42:00](logs/seven.log) | [1,058 / 1,058](logs/T-Seven.coverage) | [1,226](logs/seven-audit.log) |
| 1–8 | [certified_eight](T/Eight.lean) | [12 月 14 日 22:36:03](logs/eight.log) | [2,284 / 2,284](logs/T-Eight.coverage) | [2,611](logs/eight-audit.log) |
| 1–9 | [certified_nine](T/NineGlobal.lean) | [12 月 15 日 03:47:38](logs/global9.log) | [6,327 / 6,327](logs/T-NineGlobal.coverage) | [7,234](logs/global9-audit.log) |
| 1–10 | [certified_ten](T/Ten.lean) | [12 月 15 日 06:11:36](logs/global10.log) | [11,892 / 11,892](logs/T-Ten.coverage) | [13,334](logs/global10-audit.log) |

七圆在空环境重放。之后使用内核增量重放和分批重放，包含十圆的 [20 组面积表](logs/verified10.log)、[12 组覆盖检查](logs/verifiedf10.log)和[汇总模块](logs/global10-kernels.log)。[公理输出](logs/T-Ten-axioms.log)仅涉及 Lean 标准基础 `propext`、`Classical.choice` 和 `Quot.sound`。没有借助占位证明或项目自设公理。此处报告项目的形式化核验结果，尚无外部同行评审。

## 下载和使用

Git 直接保存可读证明、图分类、证书索引、六圆基础、历史审查与检查工具。十圆依赖的 11,892 个 T 模块中有 3,372 个直接在 Git，另外 8,520 个是自动生成的 Lean 数值证书页。它们按圆数打包为 [68 个分卷](assets.json)，保存在本仓库的 [GitHub Release](https://github.com/Jackn0/melissen/releases/tag/melissen-through-10-lean-4.34.1)。另有三个小模块支持贪心面积公式。

在本目录执行下列命令。只计算示例无需下载证书。复核十圆时，恢复程序会从本仓库的公开发布页下载并校验证书。

~~~bash
python3 -B tools/prefix_menu.py 3 4 5 10
python3 -B tools/restore.py 10
bash verify.sh --records T.Ten
~~~

最后一条核对既有记录。要重新编译、重放并执行公理检查，请运行 `bash verify.sh T.Ten`。资源需求、离线恢复和分阶段命令见[复现说明](REPRODUCE.md)。

## 三边为 3、4、5 的例子

十个圆的面积和约为 **5.16308636**，约占三角形面积的 **86.05%**。见[圆心与半径](tests/345-ten.json)。脚本以精确根式比较候选半径，图和显示的小数为近似值。[贪心公式](T/FiniteValue.lean)覆盖前十三步，十一至十三圆尚缺完整的 Lean 全局最优性证明。

![三边为 3、4、5 的三角形中的十圆布局](tests/345-ten.svg)
