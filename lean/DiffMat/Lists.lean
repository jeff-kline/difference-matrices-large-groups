module

public import DiffMat.Theorems

/-! Corollary 5. Removing the prescribed columns from the full lists. -/
@[expose] public section

namespace DiffMat
universe u v

variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {P : C → Row m → G}

/-- A partial matrix has no repeated label on any given pair. -/
def IsPartial (P : C → Row m → G) : Prop :=
  ∀ i j, i ≠ j → Function.Injective (fun c => label (P c) i j)

/-- The same tagged list is read in both orientations, with labels inverted. -/
def Coherent (X : Row m → Row m → Finset G) : Prop :=
  ∀ i j, i ≠ j → ∀ g, g ∈ X i j ↔ g⁻¹ ∈ X j i

/-- Compatibility of the indicator demand, with the common size displayed. -/
def CompatibleLists (X : Row m → Row m → Finset G) (s : ℕ) : Prop :=
  (∀ i j, i ≠ j → (X i j).card = s) ∧
  ∃ a : Row m → Group.Abelianization G, ∀ i j, i ≠ j →
    (∏ g ∈ X i j, Group.Abelianization.of g) = a i * (a j)⁻¹

/-- Each label on the lists occurs exactly once and no other label occurs. -/
def Matches (X : Row m → Row m → Finset G) (T : Set (Col m G)) : Prop :=
  IsPartial (fun c : T => readCol c.val) ∧
  ∀ i j, i ≠ j → ∀ g, g ∈ X i j ↔ ∃ c : T, label (readCol c.val) i j = g

variable [Fintype G]

/-- The finite matching premise supplied by Theorem 4 for a given deficit
budget b and forbidden set B. The order and local ban bounds needed to
establish this premise are outside the formalization. -/
def ListPrinciple (b : ℕ) (B : Set (Col m G)) : Prop :=
  ∀ (X : Row m → Row m → Finset G) (s : ℕ), Fintype.card G - b ≤ s →
    Coherent X → CompatibleLists X s →
    ∃ T : Set (Col m G), Disjoint T B ∧ Matches X T

variable [Fintype C]

open scoped Classical in
noncomputable def residual (P : C → Row m → G) (i j : Row m) : Finset G :=
  Finset.univ \ Finset.univ.image (fun c => label (P c) i j)

theorem mem_residual (i j : Row m) (g : G) :
    g ∈ residual P i j ↔ ¬ ∃ c, label (P c) i j = g := by
  classical
  simp only [residual, Finset.mem_sdiff, Finset.mem_univ, Finset.mem_image, true_and]

theorem residual_coherent (P : C → Row m → G) : Coherent (residual P) := by
  intro i j _ g
  rw [mem_residual, mem_residual]
  simp only [label_reverse _ i j, inv_inj]

theorem residual_product (hP : IsPartial P)
    {A : Type*} [CommGroup A] (π : G →* A) (hσ : (∏ g : G, π g) = 1)
    (i j : Row m) (hij : i ≠ j) :
    (∏ g ∈ residual P i j, π g) =
      (∏ c : C, π (P c i))⁻¹ * (∏ c : C, π (P c j)) := by
  classical
  let f := fun c => label (P c) i j
  have hf : Function.Injective f := hP i j hij
  have h : (∏ g ∈ residual P i j, π g) * (∏ g ∈ Finset.univ.image f, π g) = 1 :=
    (Finset.prod_sdiff (Finset.subset_univ _)).trans hσ
  rw [Finset.prod_image hf.injOn] at h
  simp only [f, label, map_mul, map_inv, Finset.prod_mul_distrib,
    Finset.prod_inv_distrib] at h
  let x := ∏ c : C, π (P c i)
  let y := ∏ c : C, π (P c j)
  have he : x⁻¹ * y * (x * y⁻¹) = 1 := by
    rw [mul_comm x (y⁻¹)]
    group
  exact mul_right_cancel (h.trans he.symm)

/-- Removing a partial array preserves both compatibility tests. -/
theorem residual_compatible (hP : IsPartial P)
    (hσ : (∏ g : G, Group.Abelianization.of g) = 1) :
    CompatibleLists (residual P) (Fintype.card G - Fintype.card C) := by
  classical
  constructor
  · intro i j hij
    unfold residual
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),
      Finset.card_image_of_injective _ (hP i j hij), Finset.card_univ, Finset.card_univ]
  · refine ⟨fun i => (∏ c : C, Group.Abelianization.of (P c i))⁻¹, ?_⟩
    intro i j hij
    rw [inv_inv]
    exact residual_product hP Group.Abelianization.of hσ i j hij

end DiffMat
