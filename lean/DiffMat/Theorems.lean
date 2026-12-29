module

public import DiffMat.Partition
public import DiffMat.Necessity

/-! Finite conclusions from Section 2. No assertion of asymptotic supply. -/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}
variable [Fintype G]

/-- Theorem 1 on the index-one side, given one input array. -/
theorem simple_spectrum (hM : HasIndex M 1) (t : ℕ) :
    ExistsSimple m G t ↔ t ≤ Fintype.card G ^ m := by
  classical
  constructor
  · rintro ⟨S, hS⟩
    refine capacity hS ?_
    intro x y h
    change normCol (readCol x.val) = normCol (readCol y.val) at h
    rw [norm_read, norm_read] at h
    exact Subtype.ext h
  · intro ht
    have hb : t ≤ (Finset.univ : Finset (Shift m G)).card := by
      rw [Finset.card_univ, shift_card]
      exact ht
    obtain ⟨S, _, hS⟩ := Finset.exists_subset_card_eq hb
    obtain ⟨hs, hi⟩ := blocks_correct hM S
    rw [hS] at hi
    exact simple_to_set hi hs

end DiffMat
