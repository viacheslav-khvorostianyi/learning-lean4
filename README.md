# learning-lean

My exercises and notes from working through
[Theorem Proving in Lean 4](https://leanprover.github.io/theorem_proving_in_lean4/).

## Setup

Requires [elan](https://github.com/leanprover/elan). The Lean version is pinned in `lean-toolchain`.

```sh
lake build          # type-check every chapter
```

Open the folder in VS Code with the **lean4** extension to get live feedback.

## Running the examples

Files contain commands such as `#check` (show the type of an expression) and
`#eval` (compute and print a value):

```lean
def f1 : Nat → Nat := fun x => x + 1

#check f1     -- f1 : Nat → Nat
#eval f1 5    -- 6
```

### In VS Code

1. Open the `learning-lean` folder itself (File → Open Folder), not a parent folder.
2. Open a file, e.g. `TPIL/Ch02_DependentTypeTheory/Examples.lean`.
3. Put the cursor on a `#check` / `#eval` line. The result shows in the **Lean Infoview**
   (`Cmd+Shift+Enter` to toggle) and on hover. A blue underline is just information,
   not an error.

If nothing shows up, run **Lean 4: Restart Server** from the command palette (`Cmd+Shift+P`).

### In the terminal

```sh
# print the output of every #check / #eval in one file
lake env lean TPIL/Ch02_DependentTypeTheory/Examples.lean

# check the whole project
lake build
```

Use `lake env lean …` rather than plain `lean …` so the project's modules can be found.

### Printing your own output

```lean
#eval IO.println s!"f1 5 = {f1 5}"   -- f1 5 = 6

#eval do
  IO.println s!"f1 1 = {f1 1}"
  IO.println s!"f1 2 = {f1 2}"
```

To run a file as a program, define a top-level `main` (outside any `namespace`),
e.g. in `Scratch/hello.lean`:

```lean
def main : IO Unit := IO.println "Hello, Lean!"
```

```sh
lake env lean --run Scratch/hello.lean
```

### Common `#eval` errors

| Error | Cause | Fix |
|-------|-------|-----|
| could not synthesize a `Repr` or `ToString` instance | evaluating a function, e.g. `#eval f1` | apply it: `#eval f1 5` |
| types are not computationally relevant | evaluating a type, e.g. `#eval Nat` | use `#check Nat` |
| expression depends on the 'sorry' axiom | the definition isn't finished yet | fill in the `sorry` (or use `#eval!`) |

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
