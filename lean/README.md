# Verification notes for JSP-000084

Appendix A lists eleven declarations from the supplied development. All eleven names were checked against the compiled declaration indexes. The main result is `Erdos66.prescribed_ncard`. Its wrapper `JSP084.prescribed` states the full result, while `JSP084.jsp_000084` specializes it to a nonzero limit.

## Provenance and verification boundary

The [published reproduction archive](https://github.com/F1Justin/MathLab/releases/tag/erdos-66-limit-v1.0.0) has SHA-256 `796d82f6db2501492fbe5c12793c04f848f955333430def4dd226ba4c49a2950`. All 197 corresponding Lean proof modules in the supplied tree match that archive after removing import lines and trimming surrounding whitespace. The release describes the contributors and terms. The comparison establishes textual correspondence and does not determine priority.

The [MIT license](LICENSE) and the original notices in the three files under FormalConjectures and FormalConjecturesForMathlib were restored from the archive. Those three files differ from the supplied refactor only in comments. See [NOTICE](NOTICE) and the [Apache license](licenses/Apache-2.0.txt).

## Reproducing the checks

Run `lake exe cache get` followed by [`./verify.sh`](verify.sh) from this directory. The cache step supplies precompiled dependencies. The project uses Lean 4.35.0. The script builds the project, runs [Audit.lean](JSP084/Audit.lean) with warnings treated as errors and invokes Lean's own kernel replay tool on the four project namespaces.

For version 3, all 220 project modules were built from source in a fresh build directory. Lake completed 4,046 jobs including dependencies. Lean's leanchecker replay completed successfully and its module list matched all 220 source paths. The [eight axiom reports](AXIOMS.txt) list only `propext`, `Classical.choice` and `Quot.sound`. The [statement](JSP084/Statement.lean) and [wrappers](JSP084/Main.lean) specify the count and quantifiers. The checks apply to Lean declarations. The English arguments and their asymptotic estimates require separate mathematical review.
