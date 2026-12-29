module

public import DiffMat.Basic

/-! Section 2. A partition of the normalized columns into index-one matrices.

For shift invariance compare Matrix.IsDifferenceMatrix.shiftColFun_left in
PaperLib. We need in addition the inverse parametrization of the whole
column space, and simplicity for any collection of shifts.
-/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}

theorem norm_shift (a : Shift m G) (c : Row m → G) :
    normCol (shifted a c) =
      ((fun i => a i * (normCol c).1 i), (normCol c).2) := by
  simp [normCol, shifted, multiplier, mul_assoc]

theorem label_shift (a : Shift m G) (c : Row m → G) (i j : Row m) :
    label (shifted a c) i j = multiplier a i * label c i j * (multiplier a j)⁻¹ := by
  simp only [label, shifted]
  group

/-- Section 2. All shifts together give each possible normalized column once. -/
theorem shift_partition (hM : HasIndex M 1) :
    Function.Bijective (fun p : Shift m G × C => normCol (shifted p.1 (M p.2))) := by
  have hp : Function.Bijective (fun c => (normCol (M c)).2) :=
    one_label_bijective hM (some none) none (by simp)
  constructor
  · rintro ⟨a, c⟩ ⟨b, d⟩ h
    change normCol (shifted a (M c)) = normCol (shifted b (M d)) at h
    rw [norm_shift, norm_shift] at h
    have hsnd := congrArg Prod.snd h
    have hcd : c = d := hp.1 hsnd
    subst d
    have hab : a = b := by
      funext i
      have hi : a i * (normCol (M c)).1 i = b i * (normCol (M c)).1 i :=
        congrFun (congrArg Prod.fst h) i
      exact mul_right_cancel hi
    rw [hab]
  · rintro ⟨y, x⟩
    obtain ⟨c, hc⟩ := hp.2 x
    let a : Shift m G := fun i => y i * ((normCol (M c)).1 i)⁻¹
    refine ⟨(a, c), ?_⟩
    change normCol (shifted a (M c)) = (y, x)
    rw [norm_shift]
    refine Prod.ext ?_ hc
    funext i
    change (y i * ((normCol (M c)).1 i)⁻¹) * (normCol (M c)).1 i = y i
    group

/-- In one block a prescribed quotient determines the old column uniquely. -/
theorem shifted_bijective (hM : HasIndex M 1) (a : Shift m G)
    (i j : Row m) (hij : i ≠ j) :
    Function.Bijective (fun c => label (shifted a (M c)) i j) := by
  have h := one_label_bijective hM i j hij
  constructor
  · intro c d e
    change label (shifted a (M c)) i j = label (shifted a (M d)) i j at e
    rw [label_shift, label_shift] at e
    exact h.1 (mul_left_cancel (mul_right_cancel e))
  · intro g
    obtain ⟨c, hc⟩ := h.2 ((multiplier a i)⁻¹ * g * multiplier a j)
    change label (M c) i j = _ at hc
    refine ⟨c, ?_⟩
    change label (shifted a (M c)) i j = g
    rw [label_shift, hc]
    group

/-- Section 2. Every subfamily of blocks is simple and has the claimed index. -/
theorem blocks_correct (hM : HasIndex M 1) (S : Finset (Shift m G)) :
    Simple (blocks M S) ∧ HasIndex (blocks M S) S.card := by
  let : Finite C := hM.1
  constructor
  · intro p q h
    have eq : (p.1.val, p.2) = (q.1.val, q.2) :=
      (shift_partition hM).1 h
    have hfst := congrArg Prod.fst eq
    have hsnd := congrArg Prod.snd eq
    exact Prod.ext (Subtype.ext hfst) hsnd
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  let F := {p : ↥S × C // label (blocks M S p) i j = g}
  let f : F → ↥S := fun p => p.val.1
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨⟨a, c⟩, hc⟩ ⟨⟨b, d⟩, hd⟩ e
      change a = b at e
      subst b
      have hcd : c = d := (shifted_bijective hM a.val i j hij).1 (hc.trans hd.symm)
      exact Subtype.ext (Prod.ext rfl hcd)
    · intro a
      obtain ⟨c, hc⟩ := (shifted_bijective hM a.val i j hij).2 g
      exact ⟨⟨(a, c), hc⟩, rfl⟩
  exact (Nat.card_congr (Equiv.ofBijective f hf)).trans (by
    rw [Nat.card_eq_fintype_card, Fintype.card_coe])

end DiffMat
