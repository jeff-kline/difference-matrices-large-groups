module

public import DiffMat.Lists

/-! Restoring the prescribed columns after matching the residual lists. -/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {P : C → Row m → G}

theorem index_one_of_bijective [Finite C]
    (h : ∀ i j, i ≠ j → Function.Bijective (fun c => label (P c) i j)) :
    HasIndex P 1 := by
  classical
  let := Fintype.ofFinite C
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  obtain ⟨c, hc⟩ := (h i j hij).2 g
  rw [Nat.card_eq_fintype_card, Fintype.card_eq_one_iff]
  exact ⟨⟨c, hc⟩, fun x => Subtype.ext ((h i j hij).1 (x.property.trans hc.symm))⟩

theorem partial_simple (hP : IsPartial P) : Simple P := by
  intro c d h
  have he := congrArg Prod.snd h
  exact hP (some none) none (by simp) he

theorem one_simple (hP : HasIndex P 1) : Simple P := by
  exact partial_simple fun i j hij => (one_label_bijective hP i j hij).1

/-- The left summand keeps the old columns in their original representatives. -/
def appendColumns (P : C → Row m → G) (T : Set (Col m G)) : C ⊕ ↥T → Row m → G :=
  Sum.elim P (fun c => readCol c.val)

variable [Fintype G] [Fintype C]

theorem restore_columns (hP : IsPartial P) {T : Set (Col m G)}
    (hT : Matches (residual P) T) : HasIndex (appendColumns P T) 1 := by
  classical
  apply index_one_of_bijective
  intro i j hij
  have hr (g : G) : (¬ ∃ c, label (P c) i j = g) ↔
      ∃ x : T, label (readCol x.val) i j = g :=
    (mem_residual i j g).symm.trans (hT.2 i j hij g)
  have hd (c : C) (x : T) : label (P c) i j ≠ label (readCol x.val) i j :=
    fun he => (hr _).mpr ⟨x, rfl⟩ ⟨c, he⟩
  constructor
  · rintro (c | x) (d | y) he
    · exact congrArg Sum.inl (hP i j hij he)
    · exact (hd c y he).elim
    · exact (hd d x he.symm).elim
    · exact congrArg Sum.inr (hT.1 i j hij he)
  · intro g
    by_cases hg : ∃ c, label (P c) i j = g
    · obtain ⟨c, hc⟩ := hg
      exact ⟨Sum.inl c, hc⟩
    · obtain ⟨x, hx⟩ := (hr g).mp hg
      exact ⟨Sum.inr x, hx⟩

/-- Corollary 5, conditional on the finite matching premise of Theorem 4.
Only the newly supplied columns must avoid the forbidden set. -/
theorem extend_partial {b : ℕ} {B : Set (Col m G)} (supply : ListPrinciple b B)
    (hσ : (∏ g : G, Group.Abelianization.of g) = 1)
    (hP : IsPartial P) (hsize : Fintype.card C ≤ b) :
    ∃ T : Set (Col m G), Disjoint T B ∧ Simple (appendColumns P T) ∧
      HasIndex (appendColumns P T) 1 := by
  obtain ⟨T, hB, hT⟩ := supply (residual P) _ (Nat.sub_le_sub_left hsize _)
    (residual_coherent P) (residual_compatible hP hσ)
  have h := restore_columns hP hT
  exact ⟨T, hB, one_simple h, h⟩

/-- Existence at index one under the same premise. The criterion is stated
in the abelianization. No group-theoretic equivalence with a Sylow test is used. -/
theorem index_one_iff {b : ℕ} {B : Set (Col m G)} (supply : ListPrinciple b B)
    (hm : 0 < m) :
    ExistsSimple m G 1 ↔ (∏ g : G, Group.Abelianization.of g) = 1 := by
  constructor
  · rintro ⟨S, hS⟩
    simpa only [pow_one] using charge_abelianization hm hS
  · intro hσ
    let Q : Empty → Row m → G := fun x => nomatch x
    have hQ : IsPartial Q := by
      intro i j hij c
      cases c
    obtain ⟨T, _, hs, hi⟩ := extend_partial supply hσ hQ (by simp)
    exact simple_to_set hi hs

end DiffMat
