# 三角形内一至六圆的贪心最优性

[研究总览](index.html) · [六页中文报告](output/pdf/Melissen-six.pdf) · [交互构造](layout.html) · [数学说明](REPORT.md) · [证明核查](REVIEW.md) · [逐轮记录](notes/log.md)

**先看题面。** [Independent/Statement.lean](Independent/Statement.lean) 只导入 Mathlib。`Feasible` 规定闭圆盘位于三角形内、内部两两不交。`Rule` 在每一步与所有可再放的圆比较。`TheoremThroughSix` 要求每个非退化三角形、每个 $1\le n\le6$ 都有这样的序列，且任意一条都能击败或追平全部合法布局。

| 目的 | 文件与定理 |
|---|---|
| 按放入时间正向编号的结果 | [Independent/Review.lean](Independent/Review.lean) 中的 `IndexedPacking.checked` |
| 严格正半径与并列选择的半径序列相同 | [Independent/Positive.lean](Independent/Positive.lean) 中的 `IndexedPacking.positive_result` |
| 每个贪心前缀都可继续 | [Six/Result.lean](Six/Result.lean) 中的 `MelissenBridge.PlaneProblem.melissen_through_six` |
| 只引五圆或六圆 | 同文件的 `melissen_five` 与 `melissen_six` |
| 最大总面积及同数量任意竞争者的比较 | 同文件的 `exact_area` 与 `comparison` |

可直接阅读 [Lean 实际打印的定义、定理和公理](logs/statements.log)。对应命令保存在 [tests/Statements.lean](tests/Statements.lean)。

### 怎样查看结果

解压后直接打开 `index.html` 或 `layout.html`。网页不需要联网。输入三个边长后选择圆数，可以查看一组圆心与半径并保存 SVG、CSV。网页是双精度演示，数学定理是 Lean 中的实数命题。

### 用有理数边长计算精确布局

只需 Python 3.9 或更新版本，无须安装数值库。命令的四个位置参数分别是 $a=BC,b=CA,c=AB$ 和圆数 $n$。支持正整数、分数与有限小数。取 $A$ 为原点，$B$ 在横轴正方向，$C$ 在上半平面。

```bash
python3 -B exact/solve.py 6 6 6 6
python3 -B exact/solve.py 3 4 5 6 --output right-six.json
python3 -B exact/solve.py --check right-six.json
python3 -B exact/solve.py 11/2 16/3 7/4 5
python3 -B exact/solve.py --check exact/equilateral.json
python3 -B exact/test.py
```

输出给出每一枚圆的顺序、精确坐标和半径，最后一行面积表达式保留因子 $\pi$。`--output` 仅创建新文件，避免覆盖已有数据。`--check` 重新计算三角形数域，逐一检验边距离、圆间距离、半径正性和各前缀面积，不调用构造过程。不能将双精度网页导出的 CSV 直接当作精确证书。

[样例 JSON](exact/equilateral.json) 中，`radicands` 给出独立正平方根的被开方数。每个数的坐标是有理数字符串数组，下标从 0 开始。下标的二进制位指定需乘入哪些平方根，最低位对应第一个平方根。例如基底为 $[2,3]$ 时，$[a,b,c,d]$ 表示 $a+b\sqrt2+c\sqrt3+d\sqrt6$。`area_over_pi` 是总面积除以 $\pi$。输出量很大时，Python 的整数位数保护和机器资源可能限制可处理的输入长度。

[核验准则](Witness/Prefix.lean) 和 [Python 实现](exact/solve.py) 分开交付。Lean 单独证明了实数上的等价命题，未验证 Python 解释器和该程序的每一次执行。[精确测试记录](logs/exact-tests.log) 给出测试规模。

### 复现主验证

建议保留原始 `logs/`，在解压副本中验证，重跑会更新同名记录。主验证使用 Bash、Python 3.9 或更新版本的标准库、Lean 4.34.1 及配套 Lake。通过 elan 运行时可用随附 `lean-toolchain` 选择工具链。首次获取 Mathlib 及依赖缓存通常需要网络和较大磁盘空间。无需安装优化求解器。

在解压后的项目根目录运行

```bash
UPSTREAM="$PWD/vendor/malfatti" bash verify.sh
```

仓库的版本见 [固定提交](https://github.com/bence-hervay/malfatti/tree/30eb1dcb9c8e720dace16f857a967b0f4d967ed0) 和 [许可证说明](licenses/NOTICE.md)。随附的 `vendor/malfatti` 只有证明和核查所需的源文件，不含已编译的 `.olean`。不指定 `UPSTREAM` 时，脚本沿用 `$HOME/.cache/melissen-lean-20261214/malfatti`，若不存在则下载固定的源码归档，并核对 SHA-256。

已编译相同上游版本时，可以指向其含 `lean/` 的根目录，运行

```bash
UPSTREAM=/path/to/malfatti BUILD_JOBS=6 REPLAY_THREADS=4 bash verify.sh --local
```

本次 DSW 通过了此路径。`--local` 仅跳过上游构建，仍会校验上游源码哈希和编译声明。在新目录编译全部主证明模块，重放内核、核对公理，再单独编译并重放独立题面与补充定理，运行正反例控制测试。成功末行是 `PASS verify.sh`。减少 `BUILD_JOBS` 和 `REPLAY_THREADS` 可降低峰值内存。

- 若要在空内核环境重放包含所有补充结论的导入闭包，给 `verify.sh` 增加 `--fresh`。这会重查 Lean 和 Mathlib 的大量声明，明显慢于逐模块重放。
- 若要另外重放上游即便没有被主定理导入的模块，运行 `UPSTREAM=/path/to/malfatti bash tools/replay-upstream.sh`。
- 已编译好的上游应使用正确的依赖版本。下方另给一种完全跳过预编译几何工程的复现方式。

### 只借用已有 Mathlib 环境

若已有 Mathlib 4.34.1 及本项目所需的依赖缓存，使用其 Lake 环境。从搜索路径剔除所有现成的四圆与六圆模块，直接从随附源码编译两个项目并审查声明。无需获取 malfatti 仓库。

```bash
export LEAN_PATH="$(cd /path/to/compiled-mathlib && lake env printenv LEAN_PATH)"
BUILD_JOBS=6 python3 -uB tools/from_mathlib.py
```

如果上述路径使用的是已编译四圆工程的 `lean/` 目录也可以。脚本会移除含 `Definitions`、`Modules`、`Results`、`Six`、`Bridge` 及 `Independent` 的原有编译目录。最后可加 `--fresh` 来额外重放 `Independent.Positive`。这一脚本不调用 Python 分类生成器，编译依赖关系从 Lean 的 `import` 获取。

### 复查额外的前缀等价定理

完成上述任一重建后，在同一项目根目录运行下列一条命令。若使用了隔离重建，保留当时的 `LEAN_PATH` 即可。

```bash
bash tools/prefix.sh
```

如果沿用 `verify.sh` 的编译目录并使用附带的上游，可执行 `UPSTREAM="$PWD/vendor/malfatti" bash tools/prefix.sh`。若使用其他已编译上游，替换成相应路径。脚本将单独编译并重放 `Witness.Prefix`，比对 [7 条公理查询](logs/prefix-axioms.log)。它是主证明之外的补充模块。

### 无须 Lean 的附加检查

```bash
python3 -B tools/crosscheck.py
bash tools/regenerate.sh
node tests/layout.cjs
```

第一条命令独立枚举无序边集，验证每层状态、每个终点的重编号、符号方案，以及所有区域的整数和有理数不等式。第二条命令在新目录重建图表和分区 Lean 代码，比较文本。第三条命令可选，需要 Node.js，测试离线演示的数值与交互逻辑。这些检查不能替代 Lean 中对实数、所有放置方式和全域覆盖的证明。


另在禁用网络请求的 Chromium 141 中，使用 `tests/browser.cjs` 验证了 1280 像素与 390 像素两种宽度的网页和文件导出。[测试日志](logs/browser.log) 列出各页结果。若要重跑，需要 Playwright Core 1.56.1 和可执行的 Chromium，使用 `CHROMIUM=/path/to/chromium node tests/browser.cjs`。无需运行这些测试就可以离线使用交付网页。

随附 HTML 均为成品。如需从 Markdown 重排版，`python3 -B tools/render.py` 使用 Python Markdown 3.8.2 和 latex2mathml 3.78.1 输出原生 MathML。研究总览由 `python3 -B tools/panel.py` 从本地状态生成。PDF 从同一份网页打印生成。可选脚本 `tools/print.cjs` 需要 Playwright Core，在 `CHROMIUM` 指定浏览器可执行路径，在 `MATH_FONT` 指定 Latin Modern Math 的 OTF 文件。中文版使用文泉驿微米黑字体。

### 可选的数值搜索重现

本次 DSW 的搜索使用 Python 3.12.13、NumPy 2.0.2、SciPy 1.13.1、Clarabel 0.11.1。在有相同依赖的环境中运行

```bash
mkdir -p .build/discovery/certs
cp certs/catalog?.json .build/discovery/certs/
(cd .build/discovery && python3 -B ../../tools/generate.py)
python3 -B tools/compare_search.py
```

不同浮点环境可能找出不同数据。`compare_search.py` 只核对解压后的数据是否逐字节相同，证明实际检查的是 `Six/Tab5` 和 `Six/Tab6` 内的整数项。若重新搜索，不要用未经核查的数据替换已验证的证明源码。

### 文件校验

`sources.sha256` 固定 196 个主证明模块、`Audit.lean`、`lean-toolchain` 与上游清单。`upstream.sha256` 固定 139 个上游文件。交付时另生成 `DELIVERY.sha256`，覆盖独立题面、证明、文档、工具、历史日志和证书等。首次运行任何会重写日志的命令前，可在项目根目录运行 `shasum -a 256 -c DELIVERY.sha256` 或 `sha256sum -c DELIVERY.sha256`。校验用于发现文件差异，数学核验依靠重编译与内核重放。

