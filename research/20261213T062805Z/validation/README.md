# 怎样独立检查本轮结论

所有命令从含有 [greedy.py](../greedy.py) 的本轮目录执行。Python 3.9 以上，保留断言。快速核验和反例检查只需标准库。编译类复算使用 Clang、C++17、带符号 128 位整数及部分程序的未定义行为检测。早期探索中的 SciPy 或符号运算脚本有单独依赖。

## 一、先检查输出及已保存记录

~~~sh
python3 -B validation/check.py --sha256
python3 -B -m unittest -v validation.test_challenge
python3 -B review/example_check.py
~~~

[check.py](check.py) 先核对 [SHA-256 清单](SHA256SUMS)，再运行 26 项构造及验证测试，独立检查五份示例的有理数见证、面积和所有圆对，再调用离线验证器核对保存的证书。最后逐行核对第 13 圆原始日志中的检查点。只跑后面几项时可省略 --sha256。[检查记录](check.log)与[反例验证测试](challenge.log)列出实际运行结果。文件哈希仅供检测归档后的改变。核对记录并不等于重复整项区间证明。

[example_check.py](../review/example_check.py) 不导入构造或验证模块，在五份归档输入各自适用的双二次域里进行精确计算，直接遍历当时所有空隙，核对所选半径和精确并列，重算圆心并检查理想圆与有理数见证的几何条件。见[记录](../review/example_check.log)。该检查器专用于五例，通用离线核验使用 [algorithm/verify.py](../algorithm/verify.py)。

## 二、检验任意新的竞争布局

[challenge.py](challenge.py) 不导入本轮算法模块。最小输入例见 [example.json](example.json)。三边的顺序为 $BC,CA,AB$，取 $A=(0,0)$、$B=(c,0)$、$C_y>0$。另一种输入是 input 中只给 vertices，值为 $A_x,A_y,B_x,B_y,C_x,C_y$ 六个数的一维数组，顺逆时针均可。圆用 disks 数组内的 x、y、r 三字段。坐标与半径可用整数、十进制字符串或分数字符串。若声明 n，须与圆数相同。无需提供接触图。

~~~sh
python3 -B validation/challenge.py validation/example.json
python3 -B validation/challenge.py algorithm/demo-100/layout.json --witness algorithm/demo-100/certificate.json
~~~

第二条命令只从证书读取半径缩放因子。无此选项时，精确检验原始数字，不作自动修补。相切圆心经过舍入后可能不可行，不能把它的打印值和理想对象混为一谈。比较单位为面积除以 $\pi$。

|返回状态|含义|
|---|---|
|rejected|格式错误、三角形退化、半径非正、越界或圆盘重叠，退出码 2|
|no_strict_gain|给定可行布局的面积不超过贪心面积的下界|
|inconclusive|落在贪心区间的不确定范围内，可提高 --digits|
|strict_counterexample|给定圆数的可行布局严格超过贪心上界，certified_gain_lower 是严格正的平方和差下界|

验证过程如下。

1. 三边输入时 $C=(u,\sqrt w)$，每面墙的包含关系只需检验 $k\sqrt w\ge b$，先分符号再平方。顶点输入时按三角形方向检验三个有向行列式，并将各自平方与边长平方乘半径平方比较。检查所有圆对的圆心距平方不小于半径和的平方。全部用有理数。
2. 用三边平方与余弦定理，向外包围各角的 $\sin(A/2)$，再包围 $q=(1-\sin(A/2))/(1+\sin(A/2))$。顶点输入时另以向外取整的周长包围内切半径平方。规范化到内切半径 1。
3. 在整数网格 $10^{-\mathrm{digits}}$ 上按[三类半径公式](../ALGORITHM.md)直接向下、向上各运行一个最大堆。根号放在分母时向相反方向舍入。子半径公式随边界半径非减，每个子项不超过父项，包括舍入后。下界遇到零半径可将该分支全部记零。由逐地址包围，两个堆取出的各秩半径确实夹住理想贪心的各秩，即使它们选择的地址不同。有限次取整在精度趋高时收敛，固定 $N$ 只需考虑深度不超过 $N$ 的有限树。并列选择不改变半径多重集。
4. 比较有理半径平方和与贪心的有理上下界。若实际存在严格优势，可将所有竞争半径先微缩，获得正余量后有理逼近圆心和半径，仍然保持严格优势。三角形本身亦可微扰到有理顶点，因为固定 $N$ 的贪心总面积是有限个连续候选和的最大值。本程序没有声称找到这样的见证。

[五项附加测试](test_challenge.py)核对恰好相等、不可行输入、正反向三角形及相切、五个示例，并在 204 个形状上把直接半径区间与离线验证器的曲率区间交叉比较。独立相交检查单独耗时 $O(N^2)$。

## 三、从源代码复算数学证明

~~~sh
python3 -B four/verify_graphs.py
python3 -B four/verify_bounds.py
python3 -B four/final_replay.py
python3 -B review/thirteen_log.py
python3 -B chamber/replay.py
python3 -B validation/coverage.py
~~~

- [四圆](../four/FOUR.md)的图数和三个区间比较，以及[短程序重放](../four/final_replay.log)，含 21 组输出和 25 个压缩输入的完整性。复算代码在其目录内处理相对路径。
- [有限定理](../FINITE.md)按逻辑次序连接各级文稿。三至六圆另存逐盒整数见证。在 atlas 目录可直接运行 python3 -B replay.py 3 4 5 6。较大级别需按[第 13 圆复算指令](../atlas/THIRTEEN.md)及所引各级说明执行，部分运行可能持续数小时。
- [chamber/replay.py](../chamber/replay.py)重编译程序、生成质量表、逐字节比对和重验两个临界区间。见[本轮末次重放](replay.log)。它只复算[临界指数证明](../chamber/THEOREM.md)中的有限计算，其余几何、解析和覆盖论证仍需审读。
- [反例搜索与验证组说明](../search/README.md)给出另一批独立重放命令。不要把探索性浮点输出计入严格证书。

## 四、第二次核算第 13 圆的 T 根

[rerun.py](rerun.py) 将原始 T 根图按进度点分成不交段。每段从压缩源中准确定位，重新编译并执行 [fast.cpp](../atlas/fast.cpp)，重新验明每个叶盒，将二分及五类终止数与原始计数的差逐一对比。不同平台的浮点建议可能造成细分树不同，计数不同会触发本脚本报错，需要检查原始验证器的完整结果。该方法复用验证器。另一个独立程序 [coverage.py](coverage.py) 从原始计数重新作差、检查有无重叠和遗漏，仅纳入完整成功的分段。可用 --list-gaps 列出本次未重复的区间，--require-all 要求全量才返回成功。

完整复核可自行选线程数及总超时，例如以下命令。临时解压约需 1.5 GB，每个进程使用独立临时目录，正常或内部超时时自动清理。输出文件名与本轮原件区分开。

~~~sh
python3 -B validation/rerun.py --jobs 4 --seconds 14400 > local-repeat.log
python3 -B validation/coverage.py --require-all local-repeat.log
~~~

本轮在剩余时限内从两端调度，日志为 [正序](rerun.log)及[逆序](reverse.log)。超时只影响额外复算，原始 [T 运行](../atlas/THIRTEEN.md) 已覆盖全部 6,070,759 张图。另有 [W12 全量复算](w12.log)。审稿中逐图复核、逐盒重算和统计验证分别列明。

## 五、检查程序是否正确标注结论边界

~~~sh
python3 -B validation/scope.py
python3 -B search/challenge_exact.py
~~~

[相邻圆数](scope.log)覆盖单位等边和三边 3、4、5 的第 13 至 14 圆、三边 1、100、100 的第 348 至 349 圆。程序同时检查两个圆数的输出前缀一致、最优性字段、理想面积与缩半径见证。较大数字的输出为未确定，不能由此判为贪心失败。第二条用另一套精确有理半角方法产生测试基准，详见[反例审查](../review/CHALLENGE.md)。

最后一次输入检查修订后，[两种解释器的记录](dual.log)分别重跑上述 5 项附加测试和 26 项构造回归，并交叉核证五例。以此记录为准。布局文件的 input 使用三边或坐标数组，数字宜写成字符串，id 和 contacts 中的编号须为整数。

[完整性清单](SHA256SUMS)涵盖已定稿的证明、源代码、归档数据和主要计算记录。排除清单自身、目录根部的 STATUS.md、REPORT.md、REVIEW.md，以及 validation 下最后汇总过程的 rerun.log、reverse.log、finish.log、coverage.log 和 checked.log。早期摘要只反映其生成时的版本。全量图输入已附，重跑验证器无需再次运行生成程序。若要重新生成压缩图或覆盖示例，宜先另存副本，避免影响原档摘要。

## 六、单文件离线测试

[单文件归档](../melissen.pyz)可单独复制。按[算法第 7 节](../ALGORITHM.md)执行。运行 python3 -B validation/portable.py 可在内存从源码重建归档并核对字节，然后在新建空目录中，仅使用此文件执行构造、重放、竞争者检查和拒绝测试。[本次运行记录](portable.log)分别用两种解释器的 -I -S -B 选项隔离项目路径、第三方库和用户设置。Python 3.9 的 zipimport 在加载验证器时可能未设置包名，已通过模块全名辨识修正。
