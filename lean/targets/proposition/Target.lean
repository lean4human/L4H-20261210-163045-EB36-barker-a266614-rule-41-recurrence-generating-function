import Mathlib

open Finset PowerSeries

/-- Rule 41 reads bit 4*l + 2*c + r of 41. -/
def A266614.rule41 (l c r : Bool) : Bool :=
  Nat.testBit 41 (4 * l.toNat + 2 * c.toNat + r.toNat)

/-- At time zero only the origin is ON. Each step updates the full integer lattice. -/
def A266614.row (g : Bool → Bool → Bool → Bool) : ℕ → ℤ → Bool
  | 0, r => decide (r = 0)
  | m + 1, r => g (A266614.row g m (r - 1)) (A266614.row g m r) (A266614.row g m (r + 1))

/-- Count the ON cells in the inclusive window from -n to n. -/
def A266614.onCount (n : ℕ) : ℕ :=
  ((Icc (-(n : ℤ)) n).filter fun x => A266614.row A266614.rule41 n x = true).card

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 5 < n →
      (A266614.onCount n : ℤ) =
        A266614.onCount (n - 2) + A266614.onCount (n - 4) - A266614.onCount (n - 6)) ∧
  (PowerSeries.mk (fun n => (A266614.onCount n : ℤ)) *
      ((1 - X) ^ 2 * (1 + X) ^ 2 * (1 + X ^ 2)) =
    1 + X ^ 2 + 3 * X ^ 3 - 2 * X ^ 4 + 5 * X ^ 5)
