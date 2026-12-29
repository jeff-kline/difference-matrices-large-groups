module

public import DiffMat.Repetition
public import DiffMat.Complement

/-! Projecting small fibers. Simplicity survives when there are more
rows than elements of the second factor. -/
@[expose] public section

namespace DiffMat
universe u v w
variable {m : ℕ} {G : Type u} [Group G] {K : Type v} [Group K] [Fintype K]
variable {C : Type w}

/-- For two projected columns to agree up to normalization, their
second-coordinate right multipliers must all be different. -/
theorem projection_simple {M : C → Row m → G × K} (hM : HasIndex M 1)
    (hK : Fintype.card K < m + 2) : Simple (fun c r => (M c r).1) := by
  classical
  intro c d h
  change normCol (fun r => (M c r).1) = normCol (fun r => (M d r).1) at h
  obtain ⟨a, ha⟩ := (normCol_eq_iff _ _).mp h
  let f : Row m → K := fun i => (M d i).2⁻¹ * (M c i).2
  have hn : ¬ Function.Injective f := by
    intro hi
    have bound := Fintype.card_le_of_injective f hi
    simp only [Row, Fintype.card_option, Fintype.card_fin] at bound
    omega
  by_contra hcd
  apply hn
  intro i j hij
  by_contra hne
  apply hcd
  apply (one_label_bijective hM i j hne).1
  change label (M c) i j = label (M d) i j
  apply Prod.ext
  · change (M c i).1 * (M c j).1⁻¹ = (M d i).1 * (M d j).1⁻¹
    rw [ha i, ha j]
    group
  · change (M c i).2 * (M c j).2⁻¹ = (M d i).2 * (M d j).2⁻¹
    have he (r : Row m) : (M c r).2 = (M d r).2 * f r := by
      dsimp only [f]
      group
    rw [he i, he j, hij]
    group

theorem simple_projection {M : C → Row m → G × K} (hM : HasIndex M 1)
    (hK : Fintype.card K < m + 2) : ExistsSimple m G (Fintype.card K) := by
  exact simple_to_set (project_one hM) (projection_simple hM hK)

variable [Fintype G]

/-- For even-order G, with Theorem 4 over G × K only, the construction handles every even
index strictly below the row count, and its complement. -/
theorem small_even_projection (hm : 0 < m) (hn : Even (Fintype.card G))
    (he : Even (Fintype.card K))
    (hK : Fintype.card K < m + 2)
    (lifted : ListPrinciple 0 (∅ : Set (Col m (G × K)))) :
    ExistsSimple m G (Fintype.card K) ∧
    ExistsSimple m G (Fintype.card G ^ m - Fintype.card K) := by
  obtain ⟨S, hS⟩ := (index_one_iff lifted hm).mpr
    (product_even_factors Group.Abelianization.of hn he)
  obtain ⟨T, hT⟩ := simple_projection hS hK
  exact ⟨⟨T, hT⟩, ⟨Tᶜ, complement_index hT⟩⟩

end DiffMat
