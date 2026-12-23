import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Squarefree.Basic

noncomputable def rocchelliPrime (n : ℕ) : ℕ := Nat.nth Nat.Prime (n - 1)

noncomputable def rocchelliProduct (n : ℕ) : ℕ :=
  ((List.range n).map (fun i => Nat.nth Nat.Prime i)).prod

def rocchelliDivisor (n d : ℕ) : Prop :=
  0 < d ∧ d ∣ rocchelliProduct n ∧ d < rocchelliPrime n

def rocchelliPrimes (n : ℕ) : Set ℕ :=
  {r | Nat.Prime r ∧ ∃ d : ℕ, rocchelliDivisor n d ∧ r + d = rocchelliProduct n / d}

noncomputable def rocchelliCount (n : ℕ) : ℕ := (rocchelliPrimes n).ncard

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∀ d : ℕ, rocchelliDivisor n d → Squarefree d) ∧
    rocchelliCount n = Set.ncard {d : ℕ | 0 < d ∧ d < rocchelliPrime n ∧ Squarefree d ∧
      ∃ r : ℕ, Nat.Prime r ∧ (r + d) * d = rocchelliProduct n}
