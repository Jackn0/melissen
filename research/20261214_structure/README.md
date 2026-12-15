# 不可分结构与多项式构造

[中文主稿](REPORT.md) · [严格条带不等式](STRIP.md) · [一般命题的必要条件](NECESSARY.md) · [复核记录](REVIEW.md) · [本地面板](index.html)

本次研究取得了带范围的结构结论。对第 N 个贪心半径至少为内切半径 1/128 的输入，研究稿给出全局最优布局的统一块大小界及理论多项式算法。枚举常数极大。尚未解决任意三角形和任意 N，也未证明新范围内的贪心最优性。

## 复算

在本目录运行。复用相邻的 20261213T062805Z 和 20261214_poly 项目文件。只执行有理数审计需 Python 标准库。重算区间证书还需带未定义行为检测的 C++17 编译器。完整重验的耗时与机器有关。

```sh
python3 -B audit.py
./replay.sh
./replay.sh --upstream
./check_lean.sh
```

最后一项需 Lean 4.8.0，可用 LEAN 环境变量指定可执行文件。复算时临时二进制和见证文件写入独立临时目录。原始证书不覆盖。

## 顶角递推原型

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r ../20261214_poly/requirements.txt
.venv/bin/python -B corner_dp.py 4 --cap 4
.venv/bin/python -B corner_dp.py 14 --cap 2 --vertices 0 0 616 0 140 480
python3 -B ../20261213T062805Z/greedy.py --vertices 0 0 616 0 140 480 -n 14 --certify --out greedy-check
```

第一个样例覆盖所有结构。第二个样例限制中央模板大小、每步新盘数和最大角区域的总用量。上限比 N 小时程序保守地标记为 restricted。程序输出的 area_over_pi 为实际总面积除以 π，disks_x_y_r 是每枚盘的圆心与半径。精确值采用 Z3 的有理数和实代数数表示。

不同小上限的结果相同不能作为全局最优证书。理论常数不适合直接传入程序。对于十四盘样例，所给的[贪心候选](greedy14/layout.svg)实际比小上限递推更好。
