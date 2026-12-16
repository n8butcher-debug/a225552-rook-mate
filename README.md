# The longest mate with king and rook against king on a square board

**Nathan Butcher** · Preprint v1 · 16 December 2026

[Read the paper](A225552_Preprint.pdf) · [Download the complete supplement](https://github.com/n8butcher-debug/a225552-rook-mate/releases/download/v1.0/A225552_Supplement.zip) · [View the search results](maxima.csv)

How long can the lone king survive if White has a king and rook and moves first? For each board size, let $a(n)$ be the maximum, over winning legal starts, of the number of White moves needed to force checkmate against best defense. [OEIS A225552](https://oeis.org/A225552) gives the following conjecture for $n \ge 25$.

$$
a(n)=2n-3+\left\lfloor\frac{n+1}{2}\right\rfloor-\left\lfloor\frac n6\right\rfloor.
$$

The paper presents a **proposed computer-assisted proof**. It is open for independent review. The exact formula for all board sizes still has four unproved checks in Lean.

## Results

- The full-board searches agree with the conjecture for all 77 sizes from 25 through 101. On the 101 by 101 board the longest win takes 234 White moves. On side 24, just outside the conjectured range, the maximum is 54 moves and the expression gives 53.
- The large-board argument combines a central defense with an attacking strategy and finite tables. Sections 4 through 6 explain how the argument transfers between board sizes. The supplement contains the detailed case analyses.
- Independently of the exact formula, Lean proves $-23 \le 3a(n)-7n \le 27$ for $n \ge 58$. This bounds the error in $a(n)/n$ by $9/n$ and gives the limiting slope $7/3$.

## Reproduce the calculations

Download the PDF and the supplement into the same directory as [SHA256SUMS](SHA256SUMS). With GNU coreutils, unzip and Python 3.10 or later, run

~~~sh
sha256sum -c SHA256SUMS
unzip -q A225552_Supplement.zip
cd A225552_Supplement
sha256sum --quiet -c SHA256SUMS
python3 check_maxima.py
~~~

The short check reads stored layers. The supplement's README also gives commands for rerunning the solvers, checking the strategy tables and building the Lean 4.33.1 project. The full Lean project is inside the supplement. [Preprint.lean](Preprint.lean) contains the additional corollaries and imports that project. The [LaTeX source](A225552_Preprint.tex) includes the figure and bibliography.

For the formal proof status, see sections 7 and 8 of the paper. Reviews of the rank-six comparison, the high-edge restarts and the transfer from isolated positions to physical boards are particularly welcome.

## Credits and license

Nathan Butcher directed the project and set the goal of checking the proposed exact formula in Lean. OpenAI ChatGPT and Codex were used extensively in developing the mathematical arguments, writing and running verification programs, constructing Lean proofs and drafting the paper. The [Left to Solve problem page](https://lefttosolve.com/p/oeis-a225552) credits the original Lean statement and earlier reduction.

The author's original contributions are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Third-party material retains its existing terms.
