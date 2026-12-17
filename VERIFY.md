# Replaying the A225552 proof

Use the [v2 proof package](https://github.com/n8butcher-debug/a225552-rook-mate/releases/download/v2.0/A225552_Lean_v2.zip). Extract it and open the A225552_Lean_v2 directory. All commands below start there unless specified otherwise.

## How to read this package

- [A225552.pdf](A225552.pdf) is a guide to the argument. Its [LaTeX source](A225552.tex) includes the diagram and compiles with two passes of pdfLaTeX.
- `Rook_Proof_29.zip` contains the full proof, definitions, supporting code, pinned project and replay instructions. Start at `A225552.lean` after extraction. The archive is unchanged from the verified project.
- [Submission.lean](Submission.lean) adds five local review declarations over those definitions. Its dependency on `A225552` is essential. The full theorem is proved in the project before H1 and H2 are derived as corollaries in this file.
- [boards.csv](boards.csv) lists the 33 finite upper bounds. [A225552_Verification_29.txt](A225552_Verification_29.txt) summarizes the staged build. [Submission.log](Submission.log) records the extra check.

The proof needs multiple files and uses `run_cmd` for certificates. The [automated checker](https://lefttosolve.com/join.txt) excludes that format. The package has no site verdict.

## What the reviewer can check quickly

From this directory, run the following commands on Linux.

```sh
sha256sum -c SHA256SUMS --quiet
python3 compare_statement.py
unzip -q Rook_Proof_29.zip
cd Rook_Proof_29
sha256sum -c SHA256SUMS --quiet
```

The comparison script checks the archived game definitions and the explicit proposition of `OMA.solution` against recorded values. To repeat the direct comparison, run the following command from the outer directory, passing a local copy of [the original file](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a225552.lean).

```sh
python3 compare_statement.py /path/to/open-math-agents/statements/oeis-a225552.lean
```

The original Git blob is `7d32088bb53c9fdd24e6ca46be9e55f7c853cf4e`. Its SHA-256 is `a9542dd93bc3b34fd7bc51faaede3814db6fcda33b35132d399595b5b051c1ff`. The 4,822 bytes from the introductory comment through the definition of `a` match the archived game body exactly. The archive uses narrower imports and a module header, and omits the upstream theorem stub. The proposition comparison ignores differences in whitespace. [Comparison.log](Comparison.log) records the direct check. Comparing sources and checking hashes are separate from Lean verification.

## Replay from source

Use Linux with Lean 4.33.1 via elan, Python 3.10 or newer with the zstandard package, g++ with C++17 and OpenMP support, and the zstd development headers. The pinned mathlib version is v4.33.1. Allow tens of gigabytes in addition to Lean and mathlib. The full build is computationally intensive. Start with an empty output directory for an independent run. Use one worker if memory is limited.

In the extracted `Rook_Proof_29` directory, run the following commands.

```sh
lake exe cache get Mathlib.Order.Lattice.Nat Mathlib.Algebra.Order.Group.Unbundled.Int
python3 replay.py --board 8 --negative --out .pilot
python3 replay.py --jobs 2 --out .replay
lake env python3 ../check_submission.py
```

The pilot checks 16 moves on side 8. It also requires Lean to reject the deliberately insufficient bound of 15. The full replay then checks the project, including all 33 finite sides. The last command checks the five review declarations and their axiom dependencies. To resume the same build, repeat the full replay command with the same output directory. The inner README details optional modes, including `--interpreted` to bypass the native decoding accelerator.

## Verification status and attribution

Lean checked the 3,189 project modules in stages with previously verified objects reused. Fresh pilot runs covered sides 8 and 25. The project recorded 357 axiom queries, and the additional file passed five more. The reported axioms were `propext`, `Classical.choice` and `Quot.sound`. An independent clean replay of the complete archive is outstanding.

The conjecture is [OEIS A225552](https://oeis.org/A225552). The original Lean statement credits Sudharsan Rajendiran. See [R1](https://github.com/lefttosolve2/open-math-agents/pull/191325) by @mbilenko03, [H1](https://github.com/lefttosolve2/open-math-agents/pull/293939) by @felayerlatos, and the separate [H2 submission](https://github.com/lefttosolve2/open-math-agents/pull/304757) by @mbilenko03. No priority is claimed.

Nathan Butcher directed the work. OpenAI's ChatGPT and Codex generated and revised the Lean proofs, certificate code and accompanying text.
