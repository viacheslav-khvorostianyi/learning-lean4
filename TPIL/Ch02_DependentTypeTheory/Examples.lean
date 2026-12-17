/-!
# Dependent Type Theory — examples

Book: https://leanprover.github.io/theorem_proving_in_lean4/ (chapter "Dependent Type Theory")
-/

namespace Ch02.Examples

/-!
'def' is used to define constants.
It could be used to define values of any type. Functions are defined using the 'def' keyword as well.
'fun' is used to define anonymous functions.
The difference between 'def' and 'fun' is that 'def' defines a named constant, while 'fun' defines an anonymous function.
 -/
def n: Nat := 1
def m: Nat := n + 1
def b1: Bool := true
def b2: Bool:= false
def f1: Nat → Nat := fun x => x + 1

 -- #check and #eval can be used to check the type of an expression and evaluate it, respectively.
#check n
#eval f1 5
/-!

-/

end Ch02.Examples
