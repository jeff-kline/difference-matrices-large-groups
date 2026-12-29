module

public import DiffMat.Cyclic
public import DiffMat.SylowSufficient

/-! Burnside transfer detects a nontrivial cyclic Sylow 2-subgroup. -/
@[expose] public section

namespace DiffMat
universe u
variable {G : Type u} [Group G] [Fintype G]

theorem image_product {A : Type*} [CommGroup A] (π : G →* A)
    (h : (∏ x : G, Group.Abelianization.of x) = 1) : (∏ x : G, π x) = 1 := by
  have he := congrArg (Group.Abelianization.lift π) h
  simpa only [map_prod, Group.Abelianization.lift_apply_of, map_one] using he

theorem sylow_even (P : Sylow 2 G) (hP : Nat.card P ≠ 1) : Even (Nat.card P) := by
  obtain ⟨k, hk⟩ := P.isPGroup.exists_card_eq
  cases k with
  | zero => exact (hP (hk.trans (pow_zero _))).elim
  | succ k =>
    rw [hk, pow_succ]
    exact Even.mul_left even_two _

theorem sylow_min_fac (P : Sylow 2 G) (hP : Nat.card P ≠ 1) :
    (Nat.card G).minFac = 2 := by
  have he : 2 ∣ Nat.card G :=
    (even_iff_two_dvd.mp (sylow_even P hP)).trans (Subgroup.card_subgroup_dvd_card (P : Subgroup G))
  have hone : Nat.card G ≠ 1 := by omega
  exact le_antisymm (Nat.minFac_le_of_dvd (by decide) he) (Nat.minFac_prime hone).two_le

/-- The obstruction survives in a commutative image supplied by transfer. -/
theorem cyclic_sylow_obstruction (P : Sylow 2 G) (hP : Nat.card P ≠ 1) (hc : IsCyclic P) :
    (∏ x : G, Group.Abelianization.of x) ≠ 1 := by
  classical
  let := hc.commGroup
  let := Fintype.ofFinite P
  have hn := hc.normalizer_le_centralizer (sylow_min_fac P hP)
  let π := MonoidHom.transferSylow P hn
  have hres : Function.Bijective (π.domRestrict (P : Subgroup G)) := by
    rw [show ⇑(π.domRestrict (P : Subgroup G)) = (fun x : P => x ^ P.index) from
      MonoidHom.transferSylow_domRestrict_eq_pow P hn]
    exact (P.isPGroup.powEquiv' P.not_dvd_index).bijective
  have hk (x : G) : (π x ^ Nat.card P) ^ P.index = 1 := by
    rw [← pow_mul, Subgroup.card_mul_index, ← map_pow, pow_card_eq_one', map_one]
  have he := product_cosets π (P : Subgroup G) P.index hk
  have hp : (∏ y : P, π y) = ∏ y : P, y :=
    Fintype.prod_equiv (Equiv.ofBijective _ hres) _ _ (fun _ => rfl)
  intro hs
  rw [image_product π hs, one_pow, hp, ← pow_mul] at he
  have hodd : ¬ Even (P.index * P.index) := by
    rw [Nat.even_mul]
    exact fun h => h.elim (sylow_index_odd P) (sylow_index_odd P)
  exact cyclic_product hc (sylow_even P hP)
    (((product_power (MonoidHom.id P) _).mp he.symm).resolve_left hodd)

/-- The exact group-theoretic test of Corollary 5, at every finite order. -/
theorem hall_paige_iff (G : Type u) [Group G] [Fintype G] :
    (∏ x : G, Group.Abelianization.of x) = 1 ↔ HallPaige G := by
  constructor
  · intro h P
    exact or_iff_not_imp_left.mpr fun hn hc => cyclic_sylow_obstruction P hn hc h
  · exact fun h => product_of_hall_paige h Group.Abelianization.of

end DiffMat
