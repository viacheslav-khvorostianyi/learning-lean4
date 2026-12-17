# learning-lean

My exercises and notes from working through
[Theorem Proving in Lean 4](https://leanprover.github.io/theorem_proving_in_lean4/).

## Setup

Requires [elan](https://github.com/leanprover/elan). The Lean version is pinned in `lean-toolchain`.

```sh
lake build          # type-check every chapter
```

Open the folder in VS Code with the **lean4** extension to get live feedback.

## Layout

```
TPIL/
  ChNN_<Chapter>/
    Examples.lean    # book examples retyped and experimented with
    Exercises.lean   # the chapter's exercises, starting as `sorry`
TPIL.lean            # root module that imports every chapter
Scratch/             # throwaway experiments (gitignored)
```

To solve an exercise, replace its `sorry` with a proof. Count what's left with:

```sh
grep -rwo sorry TPIL | cut -d/ -f2 | sort | uniq -c
```

## Progress

| Chapter | Topic                      | Examples | Exercises |
|---------|----------------------------|:--------:|:---------:|
| 2       | Dependent Type Theory      | ☐        | n/a       |
| 3       | Propositions and Proofs    | ☐        | ☐         |
| 4       | Quantifiers and Equality   | ☐        | ☐         |
| 5       | Tactics                    | ☐        | ☐         |
| 6       | Interacting with Lean      | ☐        | n/a       |
| 7       | Inductive Types            | ☐        | ☐         |
| 8       | Induction and Recursion    | ☐        | ☐         |
| 9       | Structures and Records     | ☐        | n/a       |
| 10      | Type Classes               | ☐        | n/a       |
| 11      | The Conversion Tactic Mode | ☐        | n/a       |
| 12      | Axioms and Computation     | ☐        | n/a       |
