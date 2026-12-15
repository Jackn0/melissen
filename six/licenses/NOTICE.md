# 引用与改动

[Bence Hervay 的 malfatti 工程](https://github.com/bence-hervay/malfatti/tree/30eb1dcb9c8e720dace16f857a967b0f4d967ed0) · Copyright 2026 Bence Hervay · [Apache License 2.0](malfatti-LICENSE)

本项目导入该固定版本的三角形、圆盘、角链、极值存在性、刚性、欧氏变换以及一至四圆等 Lean 模块。交付包内 `vendor/malfatti` 保存这次使用的 139 个未修改文件，包含上游 Lean 源码、检查程序、依赖版本清单和原许可证，随附子集由 [upstream.sha256](../upstream.sha256) 逐文件核对。

- [Bridge/Euclidean.lean](../Bridge/Euclidean.lean) 沿用项目先前的扩展，改写了上游 Modules/Euclidean/Bridge.lean 的零半径处理和归一化推导，以处理给定三角形的可达面积集合。
- [tests/inspect.lean](../tests/inspect.lean) 参考上游 scripts/Audit.lean 并增加了独立题面、编译产物和可达证明依赖的核对。该文件不进入数学证明依赖。

本次只在用户的 DSW 和交付目录中保留研究材料，未向外部发布。
