module

public import DiffMat.SylowCriterion
public import DiffMat.Repetition

/-! Theorem 1 and Corollary 5 in the Sylow formulation. -/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] [Fintype G]

/-- Necessity, with no matching hypothesis and even for repeated columns. -/
theorem parity_necessary {C : Type v} {M : C → Row m → G} {t : ℕ}
    (hm : 0 < m) (hM : HasIndex M t) : Even t ∨ HallPaige G := by
  rw [← hall_paige_iff, ← product_power]
  exact charge_abelianization hm hM

theorem index_one_sylow (hm : 0 < m) (base : ListPrinciple 0 (∅ : Set (Col m G))) :
    ExistsSimple m G 1 ↔ HallPaige G := by
  exact (index_one_iff base hm).trans (hall_paige_iff G)

theorem simple_sylow (hm : 0 < m) (base : ListPrinciple 0 (∅ : Set (Col m G)))
    (hp : HallPaige G) (t : ℕ) : ExistsSimple m G t ↔ t ≤ Fintype.card G ^ m := by
  obtain ⟨S, hS⟩ := (index_one_sylow hm base).mpr hp
  exact simple_spectrum hS t

theorem repeated_sylow {K : Type v} [Group K] [Fintype K] (hK : Fintype.card K = 2)
    (hm : 0 < m) (base : ListPrinciple 0 (∅ : Set (Col m G)))
    (lifted : ListPrinciple 0 (∅ : Set (Col m (G × K)))) (t : ℕ) :
    ExistsIndex m G t ↔ Even t ∨ HallPaige G := by
  rw [repeated_spectrum hK hm base lifted, hall_paige_iff]

end DiffMat
