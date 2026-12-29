module

public import DiffMat.Parity

/-! Computing a product in a commutative image using left cosets. -/
@[expose] public section

namespace DiffMat
universe u v
variable {G : Type u} [Group G] [Fintype G] {A : Type v} [CommGroup A]

/-- If raising to q kills all representative contributions, only the
product over H remains. The subgroup need not be normal. -/
theorem product_cosets (π : G →* A) (H : Subgroup G) [Fintype H] (q : ℕ)
    (kill : ∀ x : G, (π x ^ Nat.card H) ^ q = 1) :
    (∏ x : G, π x) ^ q = ((∏ h : H, π h) ^ H.index) ^ q := by
  classical
  let e : (G ⧸ H) × H ≃ G := Subgroup.groupEquivQuotientProdSubgroup.symm
  have he : (∏ x : G, π x) = ∏ z : (G ⧸ H) × H, π (z.1.out * z.2) :=
    (Fintype.prod_equiv e _ _ (fun _ => rfl)).symm
  have hi : H.index = Fintype.card (G ⧸ H) := Nat.card_eq_fintype_card
  rw [he, Fintype.prod_prod_type, ← Finset.prod_pow, hi]
  conv_rhs => rw [← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_pow]
  apply Finset.prod_congr rfl
  intro x _
  simp only [map_mul, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ,
    mul_pow, ← Nat.card_eq_fintype_card, kill, one_mul]

end DiffMat
