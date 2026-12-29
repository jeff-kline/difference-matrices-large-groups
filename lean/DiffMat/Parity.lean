module

public import DiffMat.Necessity

/-! The order of the obstruction and the direct product trick. -/
@[expose] public section

namespace DiffMat
universe u v w
variable {G : Type u} [Group G] [Fintype G] {K : Type v} [Group K] [Fintype K]
variable {A : Type w} [CommGroup A]

theorem product_square (π : G →* A) : (∏ g : G, π g) ^ 2 = 1 := by
  have h : (∏ g : G, π g) = (∏ g : G, π g)⁻¹ := by
    rw [← Finset.prod_inv_distrib]
    apply Fintype.prod_equiv (Equiv.inv G)
    intro x
    change π x = (π x⁻¹)⁻¹
    rw [map_inv, inv_inv]
  rw [sq]
  exact (congrArg (fun x => (∏ g : G, π g) * x) h).trans (mul_inv_cancel _)

theorem product_power (π : G →* A) (t : ℕ) :
    (∏ g : G, π g) ^ t = 1 ↔ Even t ∨ (∏ g : G, π g) = 1 := by
  have hs := product_square π
  constructor
  · intro h
    rcases Nat.even_or_odd t with he | ⟨q, rfl⟩
    · exact Or.inl he
    · rw [pow_succ, pow_mul, hs, one_pow, one_mul] at h
      exact Or.inr h
  · rintro (⟨q, rfl⟩ | h)
    · rw [← two_mul, pow_mul, hs, one_pow]
    · rw [h, one_pow]

theorem product_trivial_of_odd (π : G →* A) (hn : ¬ Even (Fintype.card G)) :
    (∏ g : G, π g) = 1 := by
  have h (x : G) : π x ^ Fintype.card G = 1 := by
    have he : (∏ g : G, π (x * g)) = ∏ g : G, π g :=
      Fintype.prod_equiv (Equiv.mulLeft x) _ _ (fun _ => rfl)
    simp only [map_mul, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ] at he
    exact mul_right_cancel (he.trans (one_mul _).symm)
  have hp : (∏ g : G, π g) ^ Fintype.card G = 1 := by
    rw [← Finset.prod_pow]
    exact Finset.prod_eq_one fun g _ => h g
  exact ((product_power π _).mp hp).resolve_left hn

/-- Both factors have even order. Every commutative image has trivial product. -/
theorem product_even_factors (π : G × K →* A)
    (hn : Even (Fintype.card G)) (hk : Even (Fintype.card K)) :
    (∏ x : G × K, π x) = 1 := by
  let f : G →* A := π.comp (MonoidHom.inl G K)
  let q : K →* A := π.comp (MonoidHom.inr G K)
  have h (g : G) (k : K) : π (g, k) = f g * q k := by
    change π (g, k) = π (g, 1) * π (1, k)
    rw [← map_mul]
    simp
  rw [Fintype.prod_prod_type]
  simp only [h, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
  rw [Finset.prod_pow, (product_power f _).mpr (Or.inl hk),
    (product_power q _).mpr (Or.inl hn), one_mul]

end DiffMat
