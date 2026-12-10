import Mathlib

open PowerSeries

def wishpool_target_prop : Prop :=
  let IsGeneratingSeries : PowerSeries ℤ → Prop := fun A =>
    constantCoeff A = 1 ∧
      A = 1 + X * (mk (fun n => |coeff n (invOfUnit A 1)|)) ^ 3
  (∃ A : PowerSeries ℤ, IsGeneratingSeries A) ∧
    ∀ A : PowerSeries ℤ, IsGeneratingSeries A →
      ∀ n : ℕ, coeff n A % 2 =
        (if n = 0 then 1 else (Nat.choose (4 * n - 1) n : ℤ)) % 2
