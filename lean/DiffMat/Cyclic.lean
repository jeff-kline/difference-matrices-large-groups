module

public import DiffMat.Parity

/-! The product of an even cyclic group is nontrivial. -/
@[expose] public section

namespace DiffMat
universe u

theorem even_sum_exponents {n : ℕ} (hn : 0 < n) (he : Even n) :
    ¬ n ∣ ∑ i : Fin n, i.val := by
  have hrev : (∑ i : Fin n, i.val) = ∑ i : Fin n, i.rev.val :=
    (Equiv.sum_comp (Fin.revPerm (n := n)) (fun i => i.val)).symm
  have hsum : (∑ i : Fin n, i.val) + (∑ i : Fin n, i.val) = n * (n - 1) := by
    calc
      _ = (∑ i : Fin n, i.val) + (∑ i : Fin n, i.rev.val) :=
        congrArg ((∑ i : Fin n, i.val) + ·) hrev
      _ = ∑ _ : Fin n, (n - 1) := by
        rw [← Finset.sum_add_distrib]
        apply Finset.sum_congr rfl
        intro i _
        rw [Fin.val_rev]
        omega
      _ = _ := by simp
  rintro ⟨q, hq⟩
  rw [hq, ← Nat.mul_add] at hsum
  have h := Nat.eq_of_mul_eq_mul_left hn hsum
  obtain ⟨k, hk⟩ := he
  omega

theorem cyclic_product {G : Type u} [CommGroup G] [Fintype G]
    (hc : IsCyclic G) (he : Even (Nat.card G)) : (∏ x : G, x) ≠ 1 := by
  obtain ⟨x, hx⟩ := isCyclic_iff_exists_zpowers_eq_top.mp hc
  have ho : orderOf x = Nat.card G := orderOf_eq_card_of_zpowers_eq_top hx
  let f := fun i : Fin (orderOf x) => x ^ i.val
  have hf : Function.Bijective f := by
    apply (Fintype.bijective_iff_injective_and_card f).mpr
    refine ⟨?_, by rw [Fintype.card_fin, ho, Nat.card_eq_fintype_card]⟩
    intro i j h
    exact Fin.ext (pow_injOn_Iio_orderOf i.isLt j.isLt h)
  have hprod : (∏ i : Fin (orderOf x), x ^ i.val) = ∏ g : G, g :=
    Fintype.prod_equiv (Equiv.ofBijective f hf) _ _ (fun _ => rfl)
  rw [← hprod, Finset.prod_pow_eq_pow_sum, ne_eq, ← orderOf_dvd_iff_pow_eq_one]
  exact even_sum_exponents (ho.symm ▸ Nat.card_pos (α := G)) (ho.symm ▸ he)

end DiffMat
