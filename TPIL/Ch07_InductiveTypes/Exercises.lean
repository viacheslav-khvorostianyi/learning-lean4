/-!
# Chapter 7 — Inductive Types: exercises

These exercises are open-ended: the stubs below are only a starting point.
Work inside the `Hidden` namespaces to avoid clashing with the core library.
-/

/-! ## Exercise 1
Define other operations on natural numbers: multiplication, predecessor (with
`pred 0 = 0`), truncated subtraction (`n - m = 0` when `m ≥ n`) and exponentiation.
Then prove some of their basic properties, building on what the chapter proves. -/
namespace Ch07.Ex1.Hidden

inductive Nat where
  | zero : Nat
  | succ : Nat → Nat
  deriving Repr

namespace Nat

def add (m n : Nat) : Nat :=
  match n with
  | zero   => m
  | succ n => succ (add m n)

def mul (m n : Nat) : Nat := sorry

def pred (n : Nat) : Nat := sorry

def sub (m n : Nat) : Nat := sorry

def pow (m n : Nat) : Nat := sorry

theorem mul_zero (m : Nat) : mul m zero = zero := sorry

-- Add more theorems here.

end Nat
end Ch07.Ex1.Hidden

/-! ## Exercise 2
Define operations on lists such as `length` and `reverse`, and prove:
* `length (s ++ t) = length s + length t`
* `length (reverse t) = length t`
* `reverse (reverse t) = t` -/
namespace Ch07.Ex2.Hidden

inductive List (α : Type u) where
  | nil  : List α
  | cons : α → List α → List α

namespace List

def append (as bs : List α) : List α :=
  match as with
  | nil       => bs
  | cons a as => cons a (append as bs)

instance : Append (List α) := ⟨append⟩

def length (as : List α) : Nat := sorry

def reverse (as : List α) : List α := sorry

theorem length_append (s t : List α) : length (s ++ t) = length s + length t := sorry

theorem length_reverse (t : List α) : length (reverse t) = length t := sorry

theorem reverse_reverse (t : List α) : reverse (reverse t) = t := sorry

end List
end Ch07.Ex2.Hidden

/-! ## Exercise 3
Define an inductive type of terms built from: `const n` (the natural number `n`),
`var n` (variable number `n`), `plus s t` and `times s t`. Recursively define a function
that evaluates a term with respect to an assignment of values to the variables. -/
namespace Ch07.Ex3

-- inductive Term where
--   ...

-- def Term.eval (v : Nat → Nat) : Term → Nat := ...

end Ch07.Ex3

/-! ## Exercise 4
Define the type of propositional formulas, together with: an evaluation function,
functions measuring the complexity of a formula, and a function that substitutes
another formula for a given variable. -/
namespace Ch07.Ex4

-- inductive Formula where
--   ...

end Ch07.Ex4
