# 本轮资料与范围

查询始于 2026-12-13（UTC）。引用中区分了原题、先前证明和相邻问题。对公开索引的检索未确认一般解答，这不构成原创性证明。

1. Uuganbaatar Ninjbat, [On Malfatti’s Marble Problem](https://armj.math.stonybrook.edu/html-articles/Files-2015-2024/16-47/), Arnold Math. J. 2 (2016), 309–327. §1 Problem 1 定义平面三角形内不重叠圆面积和最大问题，§3 Conjecture 1 将任意正整数圆数的贪心命题归于 Melissen。未将其与文中另一种半径和问题混淆。
2. M. Andreatta, A. Bezdek & J. P. Boroński, [The Problem of Malfatti: Two Centuries of Debate](https://andreatta.maths.unitn.it/Malfatti.pdf), Math. Intelligencer 33 (2011). 回顾两圆、三圆及一般猜想。
3. [Zalgaller 与 Los (1994)](https://doi.org/10.1007/BF01249514) 和 [Lombardi (2022 在线，2023 卷期)](https://link.springer.com/article/10.1007/s12215-022-00759-2) 处理三圆，后者摘要指出原证明数值环节并给出解析证明。不能直接推出任意 N。
4. R. Enkhbat 与 M. Barkova, [Global Search Method for Solving Malfatti’s Four Circle Problem](https://www.mathnet.ru/links/c5a022ea9da14c52f9011495531e7a10/iigum251.pdf) (2016)。全局搜索与算例，未用作全角域上界。
5. 已找到仓库原报告未读到的 [Chiang–Hoffmann–Rosen, A Generalized Malfatti Problem, 作者稿](https://publications.sci.utah.edu/publications/chiang12/Chiang_CGTA2012.pdf)。摘要和导言确认其推广研究带相切约束的六圆作图。另见 [Chiang 与 Chiang 的指定接触模式](https://www.mdpi.com/1999-4893/17/8/374) 与 [半径范围目标](https://www.mdpi.com/2227-7390/12/17/2733)。不由这些论文推出自由优化解。
6. [Fusy、Poulalhon 和 Schaeffer，Corollary 4.11](https://igm.univ-mlv.fr/~fusy/Articles/FuPoScArticle.pdf#page=14) 给出指定外三角形、固定顺序、内部顶点无标号的简单平面三角剖分计数。用于独立检查。
7. [Maio 与 Ntalampekos](https://arxiv.org/pdf/2010.15000) 讨论光滑曲线填充剩余集的维数。无限填充幂指数和有限个圆总面积问题不同，文中未用于断言本题答案。
8. 网络讨论中检出关于四圆已经解决的[非正式评论](https://www.reddit.com/r/mathematics/comments/1y4vn9f/any_new_contributions_to_the_malfatti_problem_for/)，未取得相应证明，不能用作定理或据此声称本轮首创。
9. [Jeff Erickson, Tutte’s Spring Embedding Theorem](https://jeffe.cs.illinois.edu/teaching/comptop/2023/notes/12-spring-embedding.html) 给出简单三连通平面图、严格凸固定外圈和正权平均条件下的严格凸直线嵌入。用于 [固定图凸对偶](../theory/REVERSE.md) 第 3 节。未用于判定某个具体三角剖分的圆填充必可实现。

## 极限指数的外部数值上界

Vytnova 与 Wormell 的 [Hausdorff dimension of the Apollonian gasket](https://link.springer.com/article/10.1007/s00222-024-01311-y) 定理 1.1 给出经过严格误差认证的阿波罗残余集 Hausdorff 维数 $d_A=1.305686728049877\ldots$，特别 $d_A<1.30568673$。本轮用到的严格区间为 $1.3056867280<d_A<1.3056867281$，并未重做该文高精度数值计算。取其三相切空隙内的阿波罗填充，残余集为完整残余集子集，添入的有限边界圆弧维数为 1。由本轮[任意填充的临界内容下界](../search/CONTENT.md) 得到统一最优指数 $\delta\le d_A$。仅凭该文和[邻环下界](../shear/EXPONENT.md)能夹住指数。本轮后续用[有序距离函数和区间证书](../chamber/THEOREM.md)进一步得到 $\delta=d_A$。每个有限前缀取等的问题仍然未决。

Kontorovich 与 Oh 的 [Apollonian circle packings and closed horospheres on hyperbolic 3-manifolds](https://arxiv.org/abs/0811.2236) 给有界阿波罗填充的圆数渐近式。本轮[渐近比较](../theory/ASYMPTOTIC.md)用四个起始空隙之间的有界畸变及顶角等比链转移到固定直边三角形，不将该文当作三角形自由圆数面积最优性的结论。
