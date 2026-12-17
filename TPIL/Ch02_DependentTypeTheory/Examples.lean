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
def f2:= fun x: Nat => fun y: Bool => if y then x + 1 else x - 1

-- 'let' is used to define local constants. It can be used to define values of any type. Functions can also be defined using 'let'.
def f3: Nat → Nat := fun x =>
  let y := x + 1
  y
-- 'variable' is used to declare variables that can be used in the rest of the file. It is similar to 'def', but it does not define a constant. Instead, it declares a variable that can be used in the rest of the file.
variable (x: Nat)

-- 'universe' is used to declare universe levels. Universe levels are used to avoid paradoxes in type theory. They are similar to types, but they are not types themselves. Instead, they are used to classify types. For example, Type 0 is the type of all types, Type 1 is the type of all types that are not Type 0, and so on.
universe u

inductive MyType: Type u
  | mk: MyType
deriving Repr



/- #check and #eval can be used to check the type of an expression and evaluate it, respectively. -/
#check n
#check Type u
#eval do -- do notation is used to sequence IO actions
  IO.println s!"n = {n}"
  IO.println s!"m = {m}"
  IO.println s!"f1 10 = {f1 10}"
  IO.println s!"f2 10 true = {f2 10 true}"
  IO.println s!"f2 10 false = {f2 10 false}"
  IO.println s!"f3 10 = {f3 10}"
  IO.println s!"let y := 2 + 2; y * y = {let y := 2 + 2; y * y}" -- let can be used to define local constants in expressions as well
  IO.println s!"let y := 2 + 2; let z := y * y; z + 1 = {let y := 2 + 2; let z := y * y; z + 1}"
  IO.println s!"variable x: Nat; x + 1 = {let x := 10; x + 1}" -- variable can be used to declare variables that can be used in the rest of the file

#eval IO.println s!"inductive MyType: Type u; MyType.mk = {reprStr (MyType.mk : MyType.{0})}"-- inductive types can be used to define new types. Concrete values of inductive types can be constructed using the constructors defined in the inductive type. In this case, MyType.mk is a constructor that constructs a value of type MyType.

def cosine_similarity (v1 v2: List Float): Float :=
  let dot_product := List.foldl (fun acc (x,y) => acc + x + y) 0.0 (List.zip v1 v2) -- List.zip takes two lists and returns a list of pairs. In this case, it takes two lists of floats and returns a list of pairs of floats. List.foldl takes a function, an initial value, and a list, and applies the function to the initial value and the first element of the list, then applies the function to the result and the second element of the list, and so on, until it has processed all elements of the list. In this case, it takes a function that adds two floats, an initial value of 0.0, and a list of pairs of floats, and returns the sum of all pairs of floats.
  let norm_v1 := Float.sqrt (List.foldl (fun acc x => acc + x * x) 0.0 v1) -- `List.foldl` is used to compute the sum of squares of the elements in `v1`, and then `Float.sqrt` computes the square root of that sum to get the norm of `v1`.
  let norm_v2 := Float.sqrt (List.foldl (fun acc x => acc + x * x) 0.0 v2)
  dot_product / (norm_v1 * norm_v2) -- Finally, the cosine similarity is computed as the dot product divided by the product of the norms.
#eval IO.println s!"cosine_similarity [1.0, 2.0, 3.0] [4.0, 5.0, 6.0] = {cosine_similarity [1.0, 2.0, 3.0] [4.0, 5.0, 6.0]}"

end Ch02.Examples
