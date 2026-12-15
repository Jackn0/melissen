# Checking the Lean result

[English overview](../README.md) · [中文复现说明](../REPRODUCE.md) · [Theorem](../T/Ten.lean) · [Expanded statement](../tests/VerifyTen.lean)

## Choose a check

| Goal | Command from the repository root | What success means |
| --- | --- | --- |
| Try small examples | `python3 -B tools/test_menu.py` | Exact candidate selection and numerical geometry passed the tests |
| Check the greedy area formula through 13 | `bash verify.sh T.FiniteValue` | Rebuilds the six-disc base and checks the finite formula. No certificate downloads needed |
| Examine the archive for ten | `python3 -B tools/restore.py 10` followed by `bash verify.sh --records T.Ten` | Sources, stored kernel coverage and axiom records agree. No new Lean run |
| Check the actual proof through ten | Restore first, then `bash verify.sh T.Ten` | New builds, independent statement check, axiom queries and kernel replay |

Use a 64-bit machine with Bash, Git, Python 3.10 or newer, and Lean **4.34.1** with Lake and `leanchecker` for the last two Lean builds. The [toolchain file](../lean-toolchain) pins the version for elan. A first build needs network access for pinned dependencies and Mathlib caches. Keep the source hierarchy intact. All commands here use the root of this project. Some auxiliary experiments under `research/` use an older Lean version and are outside this build.

## Restore the original Lean sources

~~~sh
git clone --branch melissen-through-10-lean-4.34.1 --depth 1 https://github.com/Jackn0/melissen.git
cd melissen
python3 -B tools/restore.py 10
~~~

For a smaller target change the number in the command. All sizes include earlier levels. Module counts refer to the `T` dependency closure only.

| Last count | Build target | Release archives | Download | Modules | Recorded axiom queries |
| --- | --- | ---: | ---: | ---: | ---: |
| 6 | [Base project](../six/README.md) | 0 | 0 | [Separate accounting](../six/REVIEW.md) | [Base audit](../six/logs/axioms.log) |
| 7 | [T.Seven](../T/Seven.lean) | 2 | 35.3 MB | [1,058](../logs/T-Seven.coverage) | [1,226](../logs/seven-audit.log) |
| 8 | [T.Eight](../T/Eight.lean) | 7 | 181.9 MB | [2,284](../logs/T-Eight.coverage) | [2,611](../logs/eight-audit.log) |
| 9 | [T.NineGlobal](../T/NineGlobal.lean) | 29 | 936.3 MB | [6,327](../logs/T-NineGlobal.coverage) | [7,234](../logs/global9-audit.log) |
| 10 | [T.Ten](../T/Ten.lean) | 68 | 2.42 GB | [11,892](../logs/T-Ten.coverage) | [13,334](../logs/global10-audit.log) |

Git holds 3,372 of the ten-disc modules. The other 8,520 are generated Lean pages in the [release](https://github.com/Jackn0/melissen/releases/tag/melissen-through-10-lean-4.34.1). Three additional modules in Git support the formula. The [downloader](../tools/restore.py) checks the size and SHA-256 of each archive against [assets.json](../assets.json), restricts extraction to expected regular files and compares every Lean source to the [original manifest](../logs/T-Ten.sha256). Local mismatches stop restoration. Completed archives can be reused.

Allow about 10 GB for the archive cache and assembled source alone. Leave additional SSD space for Mathlib, compilation and replay. A full ten-disc build can take many hours. The original checks were split across stages on a 16-core CPU machine with 64 GiB of RAM.

~~~sh
# Alternative for files obtained in advance
python3 -B tools/restore.py 10 --cache /path/to/parts --offline
# Hash-check existing sources without modifying files
python3 -B tools/restore.py 10 --check
~~~

## Build and replay

~~~sh
lean --version
bash verify.sh --records T.Ten
JOBS=4 MTHREAD=2 REPLAY_JOBS=2 bash verify.sh T.Ten
~~~

The final command writes into a new subdirectory under `.verify/`. It verifies the frozen base and the [vendored upstream](../six/upstream.sha256), builds the base and the independent problem statement, then compiles the requested closure. [Audit queries](../tools/audit.py) track named declarations and check the three permitted Lean axioms. The [replay driver](../tools/replay_clean.py) and [coverage check](../tools/coverage_check.py) account for modules, including private declarations. For ten discs the last step includes [VerifyTen](../tests/VerifyTen.lean). The expected final line is `PASS T.Ten`.

The recorded seven-disc proof used fresh replay. Later stages used incremental or grouped replay, including [20 batches of bounds](../logs/verified10.log), [12 batches of graph coverage](../logs/verifiedf10.log) and [the remaining modules](../logs/global10-kernels.log). To request a resource-intensive fresh replay of the entire closure run `bash verify.sh --fresh T.Ten`. The historical records do not claim a single fresh replay at ten.

## Reading the source

| What to inspect | Starting point |
| --- | --- |
| Euclidean geometry, time order, arbitrary competitors | [Independent definitions](../six/Independent/Statement.lean) and [quantifiers](../T/Question.lean) |
| Five and six discs | [Derivation](../six/REPORT.md), [result](../six/Six/Result.lean), [bridge](../six/Independent/Review.lean) |
| Seven through ten | [Proof notes](../REPORT.md), [induction](../T/Universal.lean), [conclusion](../T/Ten.lean) |
| Formula through thirteen | [Ties](../T/EqualRadii.lean), [finite rule](../T/FiniteRule.lean), [area formula](../T/FiniteValue.lean) |
| Limits and failed attempts | [Audit](../REVIEW.md), [early notes](../six/notes/log.md), [later notes](../notes/log.md) |
| Computer-assisted claims and executable examples | [Separate research guide](../research/README.md) |

A successful hash comparison establishes consistency with this release. To check the theorem itself, run Lean and read the statement. The computer-assisted manuscripts rely on additional mathematics and software outside this proof.
