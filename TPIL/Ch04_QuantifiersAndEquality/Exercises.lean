/-!
# Chapter 4 — Quantifiers and Equality: exercises
-/

/-! ## Exercise 1 -/
namespace Ch04.Ex1
variable (α : Type) (p q : α → Prop)

example : (∀ x, p x ∧ q x) ↔ (∀ x, p x) ∧ (∀ x, q x) := sorry
example : (∀ x, p x → q x) → (∀ x, p x) → (∀ x, q x) := sorry
example : (∀ x, p x) ∨ (∀ x, q x) → ∀ x, p x ∨ q x := sorry
-- Also: explain why the reverse implication of the last example is not provable.
end Ch04.Ex1

/-! ## Exercise 2
When a component of a formula doesn't depend on the bound variable, it can often be
pulled out of the quantifier. Prove these (one direction of the second needs classical logic). -/
namespace Ch04.Ex2
variable (α : Type) (p q : α → Prop)
variable (r : Prop)

example : α → ((∀ _x : α, r) ↔ r) := sorry
example : (∀ x, p x ∨ r) ↔ (∀ x, p x) ∨ r := sorry
example : (∀ x, r → p x) ↔ (r → ∀ x, p x) := sorry
end Ch04.Ex2

/-! ## Exercise 3: the barber paradox
In a town there is a (male) barber who shaves all and only the men who do not shave
themselves. Prove that this leads to a contradiction. -/
namespace Ch04.Ex3
variable (men : Type) (barber : men)
variable (shaves : men → men → Prop)

example (h : ∀ x : men, shaves barber x ↔ ¬ shaves x x) : False := sorry
end Ch04.Ex3

/-! ## Exercise 4
Without any parameters, write definitions for these statements. -/
namespace Ch04.Ex4

def even (n : Nat) : Prop := sorry

def prime (n : Nat) : Prop := sorry

def infinitely_many_primes : Prop := sorry

def Fermat_prime (n : Nat) : Prop := sorry

def infinitely_many_Fermat_primes : Prop := sorry

def goldbach_conjecture : Prop := sorry

def Goldbach's_weak_conjecture : Prop := sorry

def Fermat's_last_theorem : Prop := sorry
end Ch04.Ex4

/-! ## Exercise 5: existential quantifier identities -/
namespace Ch04.Ex5
open Classical
variable (α : Type) (p q : α → Prop)
variable (r : Prop)

example : (∃ _x : α, r) → r := sorry
example (a : α) : r → (∃ _x : α, r) := sorry
example : (∃ x, p x ∧ r) ↔ (∃ x, p x) ∧ r := sorry
example : (∃ x, p x ∨ q x) ↔ (∃ x, p x) ∨ (∃ x, q x) := sorry

example : (∀ x, p x) ↔ ¬ (∃ x, ¬ p x) := sorry
example : (∃ x, p x) ↔ ¬ (∀ x, ¬ p x) := sorry
example : (¬ ∃ x, p x) ↔ (∀ x, ¬ p x) := sorry
example : (¬ ∀ x, p x) ↔ (∃ x, ¬ p x) := sorry

example : (∀ x, p x → r) ↔ (∃ x, p x) → r := sorry
example (a : α) : (∃ x, p x → r) ↔ (∀ x, p x) → r := sorry
example (a : α) : (∃ x, r → p x) ↔ (r → ∃ x, p x) := sorry
end Ch04.Ex5
