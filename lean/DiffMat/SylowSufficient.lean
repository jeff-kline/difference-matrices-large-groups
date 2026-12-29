module

public import DiffMat.Cosets

/-! The Hall–Paige condition forces the product obstruction to vanish.
Use the largest cyclic 2-subgroup directly, without classifying abelian groups. -/
@[expose] public section

namespace DiffMat
universe u v

/-- Every Sylow 2-subgroup is trivial or noncyclic. -/
def HallPaige (G : Type u) [Group G] : Prop :=
  ∀ P : Sylow 2 G, Nat.card P = 1 ∨ ¬ IsCyclic P

variable {G : Type u} [Group G] [Fintype G] {A : Type v} [CommGroup A]

theorem sylow_index_odd (P : Sylow 2 G) : ¬ Even P.index := by
  exact fun h => P.not_dvd_index (even_iff_two_dvd.mp h)

theorem power_two_order (P : Sylow 2 G) (x : G) :
    ∃ i ≤ (Nat.card G).factorization 2, orderOf (x ^ P.index) = 2 ^ i := by
  have hd : orderOf (x ^ P.index) ∣ Nat.card P := by
    apply orderOf_dvd_of_pow_eq_one
    rw [← pow_mul, Subgroup.index_mul_card, pow_card_eq_one']
  rw [P.card_eq_multiplicity] at hd
  exact (Nat.dvd_prime_pow Nat.prime_two).mp hd

/-- Raising every group element to the odd part of the order leaves only
2-power orders. A maximum among them is a common multiple of them all. -/
theorem largest_two_power (P : Sylow 2 G) :
    ∃ a : G, (∀ x : G, (x ^ P.index) ^ orderOf a = 1) ∧
      ∃ i ≤ (Nat.card G).factorization 2, orderOf a = 2 ^ i := by
  classical
  obtain ⟨a, _, ha⟩ := Finset.exists_max_image Finset.univ
    (fun x : G => orderOf (x ^ P.index)) Finset.univ_nonempty
  refine ⟨a ^ P.index, ?_, power_two_order P a⟩
  intro x
  obtain ⟨i, _, hi⟩ := power_two_order P x
  obtain ⟨j, _, hj⟩ := power_two_order P a
  have h : orderOf (x ^ P.index) ≤ orderOf (a ^ P.index) := ha x (Finset.mem_univ _)
  rw [hi, hj] at h
  apply orderOf_dvd_iff_pow_eq_one.mp
  rw [hi, hj]
  exact pow_dvd_pow 2 ((pow_le_pow_iff_right₀ (by decide : 1 < (2 : ℕ))).mp h)

/-- If the obstruction survives, some cyclic 2-subgroup is already Sylow. -/
theorem product_of_hall_paige (hG : HallPaige G) (π : G →* A) :
    (∏ g : G, π g) = 1 := by
  classical
  obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 2 G))
  obtain ⟨a, ha, i, hi, he⟩ := largest_two_power P
  let H := Subgroup.zpowers a
  have hcard : Nat.card H = 2 ^ i := (Nat.card_zpowers a).trans he
  rcases hi.eq_or_lt with h | h
  · have hfull : Nat.card H = 2 ^ (Nat.card G).factorization 2 := by rw [hcard, h]
    let Q := Sylow.ofCard H hfull
    have hcyc : IsCyclic Q := by
      change IsCyclic (Subgroup.zpowers a)
      infer_instance
    have h1 := (hG Q).resolve_right (not_not.mpr hcyc)
    apply product_trivial_of_odd
    rw [← Nat.card_eq_fintype_card, ← Subgroup.card_mul_index (Q : Subgroup G), h1, one_mul]
    exact sylow_index_odd Q
  · have hidx : Even H.index := by
      have hd : 2 ^ (i + 1) ∣ Nat.card P := by
        rw [P.card_eq_multiplicity]
        exact pow_dvd_pow 2 h
      have hdiv := hd.trans (Subgroup.card_subgroup_dvd_card (P : Subgroup G))
      rw [pow_succ, ← H.card_mul_index, hcard] at hdiv
      exact even_iff_two_dvd.mpr ((Nat.mul_dvd_mul_iff_left (by positivity : 0 < 2 ^ i)).mp hdiv)
    have hk (x : G) : (π x ^ Nat.card H) ^ P.index = 1 := by
      rw [← map_pow, ← map_pow, ← pow_mul, Nat.mul_comm, pow_mul]
      change π ((x ^ P.index) ^ Nat.card (Subgroup.zpowers a)) = 1
      rw [Nat.card_zpowers, ha, map_one]
    have hc := product_cosets π H P.index hk
    have hz : (∏ y : H, π y) ^ H.index = 1 :=
      (product_power (π.comp H.subtype) _).mpr (Or.inl hidx)
    rw [hz, one_pow] at hc
    exact ((product_power π _).mp hc).resolve_left (sylow_index_odd P)

end DiffMat
