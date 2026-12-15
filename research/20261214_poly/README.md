# 精确圆填充研究 · 2026-12-14

[中文推导](REPORT.md) · [复核与限制](REVIEW.md) · [研究记录](RESEARCH-LOG.md) · [本地面板](index.html)

**一般情形仍未解。** 本目录是一次后续推导。上轮目录及其校验清单没有改动。没有自动续时。

## 运行

在本目录用 Python 3.9 或兼容环境执行。示例输入顶点为 (0,0)、(4,0)、(0,3)，允许分数或有限小数。终端直接给出 JSON。传入 N 时需同时指定普通块上限 B，另可设大块总预算 K。

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -B exact.py 4 --core 1 --budget 4 --vertices 0 0 4 0 0 3
.venv/bin/python -B -u tests.py
python3 -B census4.py
python3 -B obstruction.py
./check_lean.sh
```

最后一项使用 PATH 中的 Lean 4.8.0，也可通过环境变量 LEAN 指定可执行文件。census4.py 和 obstruction.py 不需要安装 Z3。

* 设 K=N 或 B=N 允许全部结构。枚举数量随 N 指数增长，建议只在小输入运行。在中等规模前，精确代数计算也可能已经很慢。
* 设 K=0、B=1 时只允许单圆递归。实际大量构造可用[上轮的堆算法](../20261213T062805Z/greedy.py)，一般全局最优性待证。
* 其他取值在预算和半径下限内求最大值。如果输出 scope 包含 restricted，就没有由该次运行获得全局最优保证。verified_exact_feasibility 只表示精确核验了圆盘布局的可行性和面积。
* disks_x_y_r 列出圆心和半径，area_over_pi 是总面积除以 π 的精确数值。各值用 Z3 的实代数数表达式给出，root-obj 后列出多项式及其从小到大计数的实根序号，首个序号为 1。样例见 [t4.json](t4.json)。
* [core_maps.py](core_maps.py) 摘自[上轮的同项目代码](../20261213T062805Z/four/cores.py)，保留了逐层图数检查。若枚举数目不符或求解器给出不确定，程序报错。研究稿的最坏位复杂度论证使用独立的构图编码、消元和矩阵运算。

[研究稿](REPORT.md) 里的多项式充分条件是存在固定 B，并且至少一个满接触全局最优解中，所有超过 B 的块合计仅包含对数个圆。没有证明这个条件对所有输入成立。
