# Logarithmic asymptotics for the two-summand representation function

Xiru An · English exposition · Version 4 · 20 December 2026

[Paper (PDF)](paper/Erdos-66.pdf) · [LaTeX source](paper/Erdos-66.tex) · [Lean statement](lean/JSP084/Statement.lean) · [Proof](lean/Erdos66.lean) · [Verification notes](lean/README.md)

Theorem 1 on page 1 treats [JSP-000084](https://github.com/TheJustinSunPrize/awards/blob/f6ef7124a8569d2549c2614c6cf64e8da9b32d5e/problems/catalog-0001-0100.md#JSP-000084) and [Erdős problem 66](https://www.erdosproblems.com/66). For every prescribed positive real constant, one infinite set of positive integers realizes that limit for the ordered representation count divided by the natural logarithm. The limit holds along all integers. The final corollary covers both unordered counts.

Version 4 has 27 pages. The proof overview and notation are on pages 1–3. Sections 3–6 develop the colouring, the plane construction, the six projection rounds and the mixed-radix encoding. Sections 7–9 use the same sampling keys for the nearby and distant estimates. The local, product and rectangle bounds are on pages 21–22. Section 10 on pages 23–25 passes from finite experiments to one set. Appendix A on page 26 maps the arguments to Lean. References appear on page 27.

This revision changes the exposition only. The verification notes describe the checks performed on the unchanged Lean project for version 3.

The manuscript is a Codex-assisted exposition of an existing Lean development. See the verification notes for the source comparison and limits of the checks. This draft makes no claim of priority or independent formalization.

## Rebuild the paper

From the repository root, run `cd paper && tectonic Erdos-66.tex`. Version 4 was compiled with Tectonic 0.17.0 using cached resources.

## Check the proof

The [Lean project](lean/) pins Lean 4.35.0 and its dependencies. From the repository root, run the following commands with elan installed.

```sh
cd lean
lake exe cache get
./verify.sh
```
