# The longest mate with king and rook against king on a square board

**Nathan Butcher · Version 2 · 17 December 2026**

[Read the six-page paper](A225552.pdf) · [Download the full Lean proof](https://github.com/n8butcher-debug/a225552-rook-mate/releases/download/v2.0/A225552_Lean_v2.zip) · [Replay instructions](VERIFY.md)

White has a king and rook, Black has a lone king, and White moves first. How long can Black delay mate? For every square board of side $n \ge 25$, every legal start in the formal model is won. The greatest number of White moves needed against best defense is

$$
a(n) = 2n-3+\left\lfloor\frac{n+1}{2}\right\rfloor-\left\lfloor\frac{n}{6}\right\rfloor .
$$

This is the formula in [OEIS A225552](https://oeis.org/A225552). Adding six squares to the side length adds exactly fourteen moves to the maximum. The paper gives a diagonal position attaining the bound for every side in the range.

## What changed in v2

The four outstanding checks described in the first preprint have been resolved in the Lean development. The proof covers sides 25 through 57 with [finite certificates](boards.csv), then uses a uniform argument from side 58 onward. [Submission.lean](Submission.lean) exposes the formula, the two R1 propositions, a win from every legal start and the explicit maximizing position.

Lean 4.33.1 checked the 3,189 project modules in stages, reusing previously verified objects. The [verification record](A225552_Verification_29.txt) describes the build and the fresh pilot tests. The [five additional checks](Submission.log) report only `propext`, `Classical.choice` and `Quot.sound`. A full independent replay is still needed. Reports from reviewers are welcome.

The [v2 release](https://github.com/n8butcher-debug/a225552-rook-mate/releases/tag/v2.0) includes the complete proof, preprint and replay scripts. Download the two named files listed in [SHA256SUMS.v2](SHA256SUMS.v2) to verify them together with `sha256sum -c SHA256SUMS.v2`. The [paper source](A225552.tex) includes the diagram.

## Earlier work and credits

The [first preprint](A225552_Preprint.pdf), [original supplement](https://github.com/n8butcher-debug/a225552-rook-mate/releases/download/v1.0/A225552_Supplement.zip), [search results](maxima.csv) and [v1 instructions](https://github.com/n8butcher-debug/a225552-rook-mate/blob/af7d82d91900b4b96dee6548dbd816673cf81a6b/README.md) remain available. The formal status described in v1 is historical.

The [original formal statement](https://lefttosolve.com/p/oeis-a225552) credits Sudharsan Rajendiran. See also [the R1 reduction](https://github.com/lefttosolve2/open-math-agents/pull/191325) by @mbilenko03, [H1](https://github.com/lefttosolve2/open-math-agents/pull/293939) by @felayerlatos, and [the separate H2 submission](https://github.com/lefttosolve2/open-math-agents/pull/304757) by @mbilenko03. This project makes no priority claim.

Nathan Butcher directed the project. OpenAI's ChatGPT and Codex generated and revised the Lean proofs, certificate code and exposition. The author's original contributions are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Third-party material retains its existing terms.
