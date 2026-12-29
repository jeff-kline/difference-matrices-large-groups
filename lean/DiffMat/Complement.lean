module

public import DiffMat.Incidence

/-! The exact symmetry and endpoints of the counts in Theorem 1. -/
@[expose] public section

namespace DiffMat
universe u

variable {m : ℕ} {G : Type u} [Group G] [Fintype G]

/-- Unordered sets of normalized columns with the prescribed index. -/
abbrev Solutions (m : ℕ) (G : Type u) [Group G] (t : ℕ) :=
  {S : Set (Col m G) // HasIndex (fun c : S => readCol c.val) t}

theorem set_fiber_card {X : Type u} (S : Set X) (p : X → Prop) :
    Nat.card {x : S // p x.val} = Nat.card {x : {x // p x} // x.val ∈ S} := by
  apply Nat.card_congr
  exact
    { toFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
      invFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

theorem complement_index {S : Set (Col m G)} {t : ℕ}
    (hS : HasIndex (fun c : S => readCol c.val) t) :
    HasIndex (fun c : ↥(Sᶜ) => readCol c.val) (Fintype.card G ^ m - t) := by
  classical
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  let p : Col m G → Prop := fun c => label (readCol c) i j = g
  have hs := (set_fiber_card S p).symm.trans (hS.2 i j hij g)
  have hf : Nat.card {x // p x} = Fintype.card G ^ m := (full_index m G).2 i j hij g
  refine (set_fiber_card Sᶜ p).trans ?_
  change Nat.card {x : {x // p x} // x.val ∉ S} = _
  rw [Nat.card_eq_fintype_card] at hs hf ⊢
  rw [Fintype.card_subtype_compl (fun x : {x // p x} => x.val ∈ S), hf, hs]

/-- Complementation pairs the solutions themselves, regardless of supply. -/
theorem solution_equiv (t : ℕ) (ht : t ≤ Fintype.card G ^ m) :
    Nonempty (Solutions m G t ≃ Solutions m G (Fintype.card G ^ m - t)) := by
  have back (S : Solutions m G (Fintype.card G ^ m - t)) :
      HasIndex (fun c : ↥(S.valᶜ) => readCol c.val) t := by
    have h := complement_index S.property
    rwa [Nat.sub_sub_self ht] at h
  exact ⟨{
    toFun := fun S => ⟨S.valᶜ, complement_index S.property⟩
    invFun := fun S => ⟨S.valᶜ, back S⟩
    left_inv := fun S => Subtype.ext (compl_compl S.val)
    right_inv := fun S => Subtype.ext (compl_compl S.val) }⟩

theorem count_symmetry (t : ℕ) (ht : t ≤ Fintype.card G ^ m) :
    Nat.card (Solutions m G t) = Nat.card (Solutions m G (Fintype.card G ^ m - t)) := by
  obtain ⟨e⟩ := solution_equiv t ht
  exact Nat.card_congr e

theorem empty_index (m : ℕ) (G : Type u) [Group G] :
    HasIndex (fun c : ↥(∅ : Set (Col m G)) => readCol c.val) 0 := by
  classical
  refine ⟨inferInstance, ?_⟩
  intro i j _ g
  rw [Nat.card_eq_fintype_card, Fintype.card_eq_zero_iff]
  exact ⟨fun c => c.val.property⟩

theorem count_zero (m : ℕ) (G : Type u) [Group G] [Fintype G] :
    Nat.card (Solutions m G 0) = 1 := by
  classical
  rw [Nat.card_eq_fintype_card, Fintype.card_eq_one_iff]
  refine ⟨⟨∅, empty_index m G⟩, ?_⟩
  intro S
  apply Subtype.ext
  apply Set.eq_empty_of_forall_notMem
  intro c hc
  have h := S.property.2 (some none) none (by simp) (label (readCol c) (some none) none)
  rw [Nat.card_eq_fintype_card, Fintype.card_eq_zero_iff] at h
  exact h.false ⟨⟨c, hc⟩, rfl⟩

theorem count_full (m : ℕ) (G : Type u) [Group G] [Fintype G] :
    Nat.card (Solutions m G (Fintype.card G ^ m)) = 1 := by
  have h := count_symmetry (m := m) (G := G) 0 (Nat.zero_le _)
  rw [Nat.sub_zero] at h
  exact h.symm.trans (count_zero m G)

end DiffMat
