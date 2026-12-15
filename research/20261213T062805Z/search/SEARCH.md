# 非递归核心和接触乘子的探索性搜索

这里仅列搜索记录。除明确列出的定点或有理数程序外，浮点计算均为候选筛查。当前没有通过严格检查的反例。

## 1. 前缀接触乘子

对三角形内的贪心布局，加入每枚圆时以使它固定的三个障碍（墙或更早的圆）为父节点。接触约束的一阶法向为由本圆指向障碍的单位向量 u，半径系数为 1。若当前剩余半径导数为 s，位置向量导数为 b，则三条边的乘子增量满足

    Σ λ_i=s，   Σ λ_i u_i=b.

用平面重心坐标解出三元组，对圆父节点把半径剩余量减 λ_i、位置剩余量加 λ_i u_i。初始只有新增圆的半径导数 2r 非零。三父圆都在该空隙的生成路径上，故只需从新增圆沿最后生成的父圆回溯到内切圆。若乘子负值可靠并且接触矩阵可逆，则可通过放开该接触做局部上升检验。相反，正值只给出一阶约束下的必要条件，不能证明其他图不可能更好。

[forces.cpp](forces.cpp) 与 [force_cases.py](force_cases.py) 的 [输出](forces.csv) 含 8,207 个输入，合计 7,671,200 个前缀；单次最长 100,000 圆。未发现负乘子。归一化乘子最低约 5.52×10⁻⁵。对接近退化的情况没有将此浮点结论视为严格符号证书。

## 2. 八面体后贪心填充

[octa.cpp](octa.cpp) 在三墙三角形、双壁角域和三相切空隙中，加入唯一的三圆非递归核心，再将其所有内面放入最大堆，与原域纯贪心按最大全局前缀比较。三个种子也参与排序，故可随意截取，不强制保留。面积省去共同的 π。三墙角圆的四分之一角正切表达式参考 [Malfatti circle radii](https://codegolf.stackexchange.com/questions/277902/malfatti-circle-radii/277929) 中的写法，证明不依赖该网页，见 [直接几何核验](TRI_QUARTER.md)。另外两类参数见 [局部三圆](CUSP_THREE.md) 及 [WEDGE_BOUND.md](WEDGE_BOUND.md)。

[输出](octa.csv) 中 24,566 个输入共 43,584,800 个前缀。未发现正收益。早期对双壁 179.999° 使用近乎相等的数相减形成公比，会在极小相对差时给出假阳性。稳定式是 q=[cos(θ/2)/(1+sin(θ/2))]²。[verify_wedge.py](verify_wedge.py) 用反正切级数、正弦余弦交错界、有理数、定向 Decimal 舍入和两棵分别向上或向下估计曲率的最大堆，严格排除这一个角度下八面体的全部 10,000 个前缀。曲率逐地址单调，故即使两棵堆在近并列处的排序不同，其有序半径仍逐位置形成上下界。[末项的替代总平方和与贪心总平方和之比减 1](wedge_verify.txt) 在 (−2.7759×10⁻¹¹,−2.7757×10⁻¹¹) 内。

## 3. 三至八圆不可分根图

[primitive.py](primitive.py) 引用原有 check_345.py 的带标号根图枚举，保留每条边的两端恰有两个共同邻点的图，即所有三角环都是面。对 3,4,…,8 枚内部圆依次得 1,3,12,52,241,1173 个，共 1,482 个。文件 core3.jsonl 至 core8.jsonl 各行是有向内面表，外面三点为 0,1,2，内部圆从 3 起。经 [compact.py](compact.py) 合并的 [cores.txt.in](cores.txt.in) 每行首个整数为内部圆数 n，之后为 2n+1 个三元组。

[core_scan.cpp](core_scan.cpp) 对三相切形状先在条带内解出各圆，利用反演的四项曲率通式处理不同外障碍。对双壁或三墙直接解对数半径的角亏方程。对双壁初始用单位圆锚定的 Newton 迭代在 θ→π 时会放大公共尺度误差，须用两个壁上的切足链长度逐边重定标，检验其相容性。旧 [core_scan.log](core_scan.log) 中的六行正例来自该误差，不能当作反例。重新定标后的 [core_scan.fixed.csv](core_scan.fixed.csv) 和 [core_scan.fixed.log](core_scan.fixed.log) 才是本节使用的搜索结果。未发现正收益，未出现求解失败。

| 形状 | 输入数 | 计入所有核心的前缀比较数 |
| --- | ---: | ---: |
| 三墙 | 902 | 475,757,568 |
| 双壁 | 409 | 393,808,896 |
| 三相切 | 500 | 1,062,297,600 |
| 合计 | 1,811 | 1,931,864,064 |

此外 [bipyramid.cpp](bipyramid.cpp) 可以直接计算双锥的各个环圆曲率，输入 a,b,c,m,n 为空格分隔的三条外障碍曲率、核心圆数、前缀上限。沿双锥路线随后转入 [一致渐近定理](UNIFORM_BIPYRAMID.md)，不以数值拟合作为根据。

## 4. 重放命令

在当前目录，普通 C++17 编译器和 Python 3 即可。核心列表已经随附，不必反复生成。若要复查枚举，使用 python3 -B primitive.py 8 后用 python3 -B compact.py 重新汇总。以下输出改用 replay 前缀，不会覆盖现有日志。

    clang++ -std=c++17 -O3 forces.cpp -o forcecheck
    clang++ -std=c++17 -O3 octa.cpp -o octacheck
    clang++ -std=c++17 -O3 core_scan.cpp -o corescan
    python3 force_cases.py | ./forcecheck >replay-forces.csv
    python3 octa_cases.py | ./octacheck >replay-octa.csv
    python3 scan_cases.py | ./corescan cores.txt.in >replay-core.csv
    python3 verify_wedge.py
    python3 verify_endpoints.py
