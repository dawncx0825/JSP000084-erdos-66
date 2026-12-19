# Verification notes for JSP-000084

Appendix A lists eleven declarations from the supplied development. All eleven names were checked against the compiled declaration indexes. The main result is `Erdos66.prescribed_ncard`. Its wrapper `JSP084.prescribed` states the full result, while `JSP084.jsp_000084` specializes it to a nonzero limit.

## Provenance and verification boundary

The [published reproduction archive](https://github.com/F1Justin/MathLab/releases/tag/erdos-66-limit-v1.0.0) has SHA-256 `796d82f6db2501492fbe5c12793c04f848f955333430def4dd226ba4c49a2950`. All 197 corresponding Lean proof modules in the supplied tree match that archive after removing import lines and trimming surrounding whitespace. The release describes the contributors and terms. The comparison establishes textual correspondence and does not determine priority.

The local audit used Lean 4.35.0 Lake hashes. The supplied build traces matched 216 of 220 source files and all 660 checked compiled outputs. Three of the four changed files matched the archived sources at build time and the differences from those sources were confined to comments. The fourth file was `JSP084/Main.lean`. The existing audit trace reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. The local package link was broken, so the current tree has not been independently rebuilt in this audit.

This repository contains the English exposition and verification notes. It does not redistribute the Lean sources or certify a new kernel replay.
