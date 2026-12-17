/-!
# Chapter 8 — Induction and Recursion: exercises
-/

/-! ## Exercise 1
In a `Hidden` namespace, use the equation compiler (pattern matching) to define
addition, multiplication and exponentiation on natural numbers, then use it to derive
some of their basic properties. -/
namespace Ch08.Ex1.Hidden

-- Define your own `Nat`, `add`, `mul`, `pow` here and prove properties.

end Ch08.Ex1.Hidden

/-! ## Exercise 2
Use the equation compiler to define basic list operations (like `reverse`) and prove
theorems about lists by induction, e.g. `reverse (reverse xs) = xs`. -/
namespace Ch08.Ex2.Hidden

end Ch08.Ex2.Hidden

/-! ## Exercise 3
Define your own function for course-of-values recursion on the natural numbers.
Then see whether you can define `WellFounded.fix` on your own. -/
namespace Ch08.Ex3

end Ch08.Ex3

/-! ## Exercise 4
Following the section on dependent pattern matching, define a function that appends
two vectors. This is tricky: you will need an auxiliary function. -/
namespace Ch08.Ex4

inductive Vector (α : Type u) : Nat → Type u
  | nil  : Vector α 0
  | cons : α → {n : Nat} → Vector α n → Vector α (n + 1)

-- def Vector.append ...

end Ch08.Ex4

/-! ## Exercise 5: arithmetic expressions and constant fusion -/
namespace Ch08.Ex5

inductive Expr where
  | const : Nat → Expr
  | var : Nat → Expr
  | plus : Expr → Expr → Expr
  | times : Expr → Expr → Expr
  deriving Repr

open Expr

/-- Represents `(v₀ * 7) + (2 * v₁)`. -/
def sampleExpr : Expr :=
  plus (times (var 0) (const 7)) (times (const 2) (var 1))

/-- Evaluate an expression, mapping each `var n` to `v n`. -/
def eval (v : Nat → Nat) : Expr → Nat
  | const _     => sorry
  | var n       => v n
  | plus _ _    => sorry
  | times _ _   => sorry

def sampleVal : Nat → Nat
  | 0 => 5
  | 1 => 6
  | _ => 0

-- Try it out. You should get 47 here.
-- #eval eval sampleVal sampleExpr

/-- Simplify a `plus` or `times` of two constants into one constant. -/
def simpConst : Expr → Expr
  | plus (const n₁) (const n₂)  => const (n₁ + n₂)
  | times (const n₁) (const n₂) => const (n₁ * n₂)
  | e                           => e

/-- Constant fusion: simplify the arguments recursively, then apply `simpConst`. -/
def fuse : Expr → Expr := sorry

theorem simpConst_eq (v : Nat → Nat) :
    ∀ e : Expr, eval v (simpConst e) = eval v e :=
  sorry

theorem fuse_eq (v : Nat → Nat) :
    ∀ e : Expr, eval v (fuse e) = eval v e :=
  sorry

end Ch08.Ex5
