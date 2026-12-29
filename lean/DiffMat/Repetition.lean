module

public import DiffMat.Completion
public import DiffMat.Parity

/-! All indices when a column can be used more than once. -/
@[expose] public section

namespace DiffMat
universe u v w
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {K : Type w} [Group K]

theorem copies_index {M : C → Row m → G} {t : ℕ} (hM : HasIndex M t) (q : ℕ) :
    HasIndex (fun x : C × Fin q => M x.1) (t * q) := by
  classical
  let : Finite C := hM.1
  let := Fintype.ofFinite C
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  let e : {x : C × Fin q // label (M x.1) i j = g} ≃
      {c : C // label (M c) i j = g} × Fin q :=
    { toFun := fun x => (⟨x.val.1, x.property⟩, x.val.2)
      invFun := fun x => ⟨(x.1.val, x.2), x.1.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  refine (Nat.card_congr e).trans ?_
  have h := hM.2 i j hij g
  rw [Nat.card_eq_fintype_card] at h ⊢
  rw [Fintype.card_prod, Fintype.card_fin, h]

/-- Forgetting the second coordinate replaces each first-coordinate label
by all its lifts, one column per lift. -/
theorem project_one [Fintype K] {M : C → Row m → G × K} (hM : HasIndex M 1) :
    HasIndex (fun c r => (M c r).1) (Fintype.card K) := by
  refine ⟨hM.1, ?_⟩
  intro i j hij g
  have h := one_label_bijective hM i j hij
  let F := {c : C // (label (M c) i j).1 = g}
  let f : F → K := fun c => (label (M c.val) i j).2
  have hf : Function.Bijective f := by
    constructor
    · intro a b he
      exact Subtype.ext (h.1 (Prod.ext (a.property.trans b.property.symm) he))
    · intro k
      obtain ⟨c, hc⟩ := h.2 (g, k)
      have h1 := congrArg Prod.fst hc
      have h2 := congrArg Prod.snd hc
      exact ⟨⟨c, h1⟩, h2⟩
  exact (Nat.card_congr (Equiv.ofBijective f hf)).trans Nat.card_eq_fintype_card

variable [Fintype G]

/-- The number of columns is forced. Column repetitions are permitted. -/
def ExistsIndex (m : ℕ) (G : Type u) [Group G] [Fintype G] (t : ℕ) : Prop :=
  ∃ M : Fin (Fintype.card G * t) → Row m → G, HasIndex M t

theorem exists_index {M : C → Row m → G} {t : ℕ} (hM : HasIndex M t) :
    ExistsIndex m G t := by
  classical
  let : Finite C := hM.1
  let := Fintype.ofFinite C
  let e := Fintype.equivFinOfCardEq (index_size hM)
  refine ⟨fun x => readCol (normCol (M (e.symm x))), index_transport hM e ?_⟩
  intro c
  rw [e.symm_apply_apply]

/-- Theorem 1 with repetitions, assuming index-one supply from Theorem 4
for full lists over G and its product with a group of order two. -/
theorem repeated_spectrum [Fintype K] (hK : Fintype.card K = 2) (hm : 0 < m)
    (base : ListPrinciple 0 (∅ : Set (Col m G)))
    (lifted : ListPrinciple 0 (∅ : Set (Col m (G × K)))) (t : ℕ) :
    ExistsIndex m G t ↔ Even t ∨ (∏ g : G, Group.Abelianization.of g) = 1 := by
  classical
  constructor
  · rintro ⟨M, hM⟩
    exact (product_power _ _).mp (charge_abelianization hm hM)
  · intro ht
    by_cases hs : (∏ g : G, Group.Abelianization.of g) = 1
    · obtain ⟨S, hS⟩ := (index_one_iff base hm).mpr hs
      have h := copies_index hS t
      rw [one_mul] at h
      exact exists_index h
    · have hn : Even (Fintype.card G) := by
        by_contra ho
        exact hs (product_trivial_of_odd Group.Abelianization.of ho)
      have hk : Even (Fintype.card K) := hK.symm ▸ even_two
      obtain ⟨S, hS⟩ := (index_one_iff lifted hm).mpr
        (product_even_factors Group.Abelianization.of hn hk)
      obtain ⟨q, rfl⟩ := ht.resolve_right hs
      have h := copies_index (project_one hS) q
      rw [hK, two_mul] at h
      exact exists_index h

end DiffMat
