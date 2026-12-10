import Mathlib.Data.Nat.Cast.Field
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-- The reduced denominator of the OEIS A302975 ratio. -/
def KrizekA302975.D (n : ℕ) : ℕ :=
  (((Nat.divisors n).card : ℚ) ^ n /
    (n : ℚ) ^ (Nat.divisors n).card).den

/-- Every term of OEIS A302975 is a square. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → IsSquare (KrizekA302975.D n)
