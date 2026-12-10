-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.AbsoluteReciprocalCubeParity

open D5.S1.Recurrence.Parity.AbsoluteReciprocalCubeParity
  (generatingSeries generating_equation generating_unique a_zero hanna_conjecture)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · exact ⟨generatingSeries, generating_equation⟩
  · intro A hA n
    have hSeries : A = generatingSeries := generating_unique A hA.1 hA.2
    rw [hSeries]
    simp only [generatingSeries, PowerSeries.coeff_mk]
    by_cases hn : n = 0
    · subst n
      simp [a_zero]
    · rw [if_neg hn]
      exact hanna_conjecture n (Nat.pos_of_ne_zero hn)
