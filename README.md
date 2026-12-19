# Logarithmic asymptotics for the two-summand representation function

Xiru An · English exposition · Version 2 · 19 December 2026

[Paper (PDF)](paper/Erdos-66.pdf) · [LaTeX source](paper/Erdos-66.tex) · [Verification notes](lean/README.md)

Theorem 1 on page 1 treats [JSP-000084](https://github.com/TheJustinSunPrize/awards/blob/f6ef7124a8569d2549c2614c6cf64e8da9b32d5e/problems/catalog-0001-0100.md#JSP-000084) and [Erdős problem 66](https://www.erdosproblems.com/66). For every prescribed positive real constant, one infinite set of positive integers realizes that limit for the ordered representation count divided by the natural logarithm. The limit holds along all integers. The final corollary covers both unordered counts.

Section 6 gives the mixed-radix count. Sections 7–9 construct the common experiment and control nearby and distant stages. Section 10 on page 15 passes to a single set. Appendix A on page 16 gives the correspondence with the Lean declarations.

The manuscript is a Codex-assisted exposition of an existing Lean development. See the verification notes for the source comparison and limits of the checks. This draft makes no claim of priority or independent formalization.

## Rebuild the paper

From the repository root, run `cd paper && tectonic Erdos-66.tex`. Version 2 was compiled with Tectonic 0.17.0 using cached resources.
