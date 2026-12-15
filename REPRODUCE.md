# 从仓库复现一至十圆证明

本工程固定 **Lean 4.34.1**。以下命令在仓库根目录运行。建议使用 64 位 Linux 或 macOS、Bash、Python 3.10 以上和 Git。下载公开分卷无需登录 GitHub。`research/` 中零散的旧版 Lean 实验有各自环境，不属于这个工程。

~~~bash
git clone --branch melissen-through-10-lean-4.34.1 --depth 1 https://github.com/Jackn0/melissen.git
cd melissen
~~~

如已克隆，进入仓库根目录即可。要阅读题面、证明过程、上界检查原理或计算例子，可以直接使用 Git 中的文件。无需凭据访问任何研究机器。

## 1. 一个小例子

~~~bash
python3 -B tools/prefix_menu.py 3 4 5 10 --svg melissen-ten.svg
python3 -B tools/test_menu.py
~~~

脚本按精确代数比较选择候选，再给出指定精度的坐标、半径和面积。示例应输出 `5.163086358550555650267743157` 附近的面积。该数值测试独立于 Lean。

## 2. 恢复要核验的圆数

大体积文件是原始 `.lean` 数值证书页。恢复程序只解出所选目标依赖的文件，按 [assets.json](assets.json) 核对每一卷的长度和 SHA-256，再按原始清单核对每个源文件。已展开且完整的分卷可在重跑时跳过。遇到内容不同的本地文件会停止，不会用下载的文件替换它。

| 目标 | 应运行的恢复命令 | 累计分卷 | 压缩大小 | 原始逐文件摘要 |
| --- | --- | ---: | ---: | --- |
| 一至六圆 | Git 中已有全部文件 | 0 | — | [六圆归档](six/DELIVERY.sha256) |
| T.Seven | `python3 -B tools/restore.py 7` | 2 | 35.3 MB | [1,058 个模块](logs/T-Seven.sha256) |
| T.Eight | `python3 -B tools/restore.py 8` | 7 | 181.9 MB | [2,284 个模块](logs/T-Eight.sha256) |
| T.NineGlobal | `python3 -B tools/restore.py 9` | 29 | 936.3 MB | [6,327 个模块](logs/T-NineGlobal.sha256) |
| T.Ten | `python3 -B tools/restore.py 10` | 68 | 2.42 GB | [11,892 个模块](logs/T-Ten.sha256) |

默认缓存是 `.assets/`。十圆所需 T 源码合计 7,465,884,750 字节，包含 Git 中的文件。缓存加展开文件约需 10 GB。编译、Mathlib 与各次重放另需空间。若网络不稳，可重新运行同一恢复命令。

~~~bash
# 按需从此仓库的公开版下载并核查
python3 -B tools/restore.py 10

# 若已从同一 Release 下载各分卷，可改用本地目录
python3 -B tools/restore.py 10 --cache /path/to/parts --offline

# 只读检查展开后的文件，不联网
python3 -B tools/restore.py 10 --check
~~~

只需选择一种恢复方式。`--check` 只核对现有文件。若无法下载，可在[发布页](https://github.com/Jackn0/melissen/releases/tag/melissen-through-10-lean-4.34.1)手动下载相应分卷，再用离线方式核查。

## 3. 核对历史记录

恢复对应分卷后执行任意一条。若已恢复十圆，则四条都能运行。

~~~bash
bash verify.sh --records T.Seven
bash verify.sh --records T.Eight
bash verify.sh --records T.NineGlobal
bash verify.sh --records T.Ten
~~~

`--records` 先检查一至六圆快照及固定上游文件，再从指定目标递归枚举导入、重算哈希、重新提取公开具名声明、逐条核对公理输出，最后验证重放记录覆盖所有目标模块。成功末行是 `Offline records consistent. This did not run Lean.`。此模式不重新执行 Lean。

## 4. 用 Lean 重新证明

初次跑完整十圆会涉及大规模编译和重放。原证明在 16 核、64 GiB 内存级别的 CPU 环境中分批完成。完整构建需要额外的 SSD 空间，可能持续数小时或更久。不同机器耗时和内存占用可能差异很大。

~~~bash
lean --version
JOBS=4 MTHREAD=2 REPLAY_JOBS=2 bash verify.sh T.Ten
~~~

[verify.sh](verify.sh) 会在 `.verify/new.*` 中运行，不覆盖已保留的日志。

1. 核对 [six](six/) 内的原始六圆文件和固定上游，复制一份到隔离目录。默认使用随附的 [malfatti 源码](six/vendor/malfatti)，首次使用 Lake 需要能下载 Mathlib 依赖及缓存。重建六圆与独立题面，检查公理并重放。
2. 将六圆主工程与独立题面各自的编译输出都加入 `LEAN_PATH`。根据所选目标清单装入 T 目录里的源码，检查 SHA-256，按依赖顺序构建。
3. [audit.py](tools/audit.py) 生成公开声明查询并执行 Lean。新清单必须与原始清单逐字节一致。只接受 `propext`、`Classical.choice`、`Quot.sound`。
4. 七圆使用 `leanchecker --fresh`。八至十圆增量使用 `leanchecker -v` 或 [ReplayBatch.lean](tools/ReplayBatch.lean) 的内核重放。最后由 [coverage_check.py](tools/coverage_check.py) 核验覆盖。十圆还运行 [VerifyTen.lean](tests/VerifyTen.lean)。成功末行是 `PASS T.Ten`。

可换成表中其他目标。只想重新检查 181 项贪心公式，可用 `bash verify.sh T.FiniteValue`，它包含六圆重建，无需下载面积证书。若要核对该公式的历史记录，`--records T.FiniteValue` 复用七圆的整组重放记录，需先恢复七圆。

已构建固定提交的上游时可通过下列命令重用该上游环境。脚本仍会检查上游文件哈希与声明，并从头构建本项目模块。`UPSTREAM` 指向含 `lean/` 的目录。

~~~bash
UPSTREAM=/path/to/malfatti JOBS=4 bash verify.sh --local T.Ten
~~~

需要单次从空环境重放整棵十圆依赖树时可选择 `bash verify.sh --fresh T.Ten`，资源需求会更高。[历史记录](REVIEW.md)中十圆采用分批增量核验。只验证六圆可在干净副本中按 [six/README.md](six/README.md) 操作。直接单独运行六圆脚本会刷新该副本的日志。

## 5. 版本与审查边界

[six/](six/) 保留当时交付的 1,550 个文件及其清单。上游固定提交为 `30eb1dcb9c8e720dace16f857a967b0f4d967ed0`，授权见 [NOTICE](six/licenses/NOTICE.md)。[七至十圆日志](notes/log.md)摘录主线进度，研究期的临时数据库、数值优化器、DSW 环境和编译缓存均无需带入验证。

仓库版改动集中在证书分卷、提取工具和重建入口。核验按原有 Lean 文件的逐个 SHA-256 进行。七至十圆的 T 源码、已保存的主定理、公开公理输出和重放记录均来自同一冻结版本。
