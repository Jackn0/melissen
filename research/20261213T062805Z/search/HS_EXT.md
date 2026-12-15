# 双壁混合导数的 $2\le s\le 11/5$ 扩展

采用 [HS](HS.md) 的记号。输入改为 [100 张参数权表](../review/cusp/extended/manifest.txt)，上游区域、分片和密度的正性及数值包围另由 [BEYOND](../review/cusp/BEYOND.md) 及其生成脚本确定。本稿验证该测度的式 (10) 归一后的符号，包括 $s=2$。由于 $2-s$ 已提出，原始标准函数在 $s>2$ 处有
$$
                 F_{ac}>0,\quad F_{bc}>0,\quad
                 F_{cc}|_{y=1}>0,\quad F_c<0\quad(0\le y<1)
$$
其中最后的区间限制只用于 $F_c$，前两项在闭室的物理部分均成立。

令
$$
 A_1=s(s-1)/2,\qquad A_2=s(s+1)(s-1)(2-s)/8\le0,\quad x=1/k .
$$
关于 $L(k)$ 的积分公式见 [HYPER_SIGN](HYPER_SIGN.md) 式 (4)。因 $1\le s-1\le1.2$，对 $(1+tx/2)^{s-1}$ 用一、二次 Taylor 包围，得到
$$
      1+A_1 x\le L(k)\le1+A_1 x-A_2x^2 .
$$
对导数中的 $(1+tx/2)^{s-2}$ 用常数和切线包围，得到
$$
          A_1x\le -k L'(k)\le A_1x-2A_2x^2 .
$$
相除给出 $e_m$ 的新上下界。另有 $e_m\le A_1 x$，因 $-2A_2\le1\le A_1^2$。故 [HS](HS.md) 中的尾项 $\bar\kappa_3$ 可以沿用。

无穷尾系数 31 替换为 40。令 $X=\pi\sqrt2$，使用 $s=2.2$ 处的 $A_1,-A_2$ 作上界，则
$$
 \frac{3^{3.2}(1+A_1/(3X)-A_2/(9X^2))}{1-(4/3)^{5.2}\cdot.012}<40 .
$$
见 [hs_ext_bounds.py](hs_ext_bounds.py) 的有理数核查。其余公式、中心化及每箱正负部乘法次序均同 [HS](HS.md)。

重放命令如下。

~~~sh
python3 -B hs_ext_bounds.py
c++ -std=c++17 -O3 -Wall -Wextra -ftrapv hs_ext.cpp -o hs_ext
python3 -B hs_extended.py
~~~

[常数日志](hs_ext_bounds.log) 和 [标准重放](hs_extended.log) 均通过。采用 [hs_ext.cpp](hs_ext.cpp) 与 [hs_extended.py](hs_extended.py)，$2^{-36}$ 定点、64 组横箱和闭二分。100 段覆盖 $[2,2.2]$，合计 105,216 盒，零空盒，52,658 个通过叶，1,526,814 个三角函数节点，最大外层深度 14，无未决。
