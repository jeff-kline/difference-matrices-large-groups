module

public import DiffMat.Incidence

/-! Section 3. Exact pairwise independence of distinct tagged parts. -/
@[expose] public section

namespace DiffMat
universe u

abbrev Edge (m : ℕ) := {p : Fin (m + 2) × Fin (m + 2) // p.1 < p.2}

variable {m : ℕ} {G : Type u} [Group G]

noncomputable def rowOrder (m : ℕ) : Fin (m + 2) ≃ Row m :=
  (Fintype.equivFinOfCardEq (by simp [Row] : Fintype.card (Row m) = m + 2)).symm

noncomputable def edgeLabel (e : Edge m) (c : Col m G) : G :=
  label (readCol c) (rowOrder m e.val.1) (rowOrder m e.val.2)

theorem edge_ne (e : Edge m) : rowOrder m e.val.1 ≠ rowOrder m e.val.2 := by
  exact fun h => e.property.ne ((rowOrder m).injective h)

/-- The second edge has an endpoint outside the first. -/
theorem spare_row (e f : Edge m) (hef : e ≠ f) :
    (rowOrder m f.val.1 ≠ rowOrder m e.val.1 ∧ rowOrder m f.val.1 ≠ rowOrder m e.val.2) ∨
    (rowOrder m f.val.2 ≠ rowOrder m e.val.1 ∧ rowOrder m f.val.2 ≠ rowOrder m e.val.2) := by
  simp only [ne_eq, Equiv.apply_eq_iff_eq]
  by_contra! h
  apply hef
  have hi := e.property
  have hj := f.property
  apply Subtype.ext
  exact Prod.ext (by omega) (by omega)

/-- Change one label from y to z while leaving the first part fixed. -/
theorem change_label (e f : Edge m) (hef : e ≠ f) (y z : G) :
    ∃ a : Row m → G, ∀ c : Col m G, edgeLabel e (twist a c) = edgeLabel e c ∧
      (edgeLabel f c = y ↔ edgeLabel f (twist a c) = z) := by
  classical
  rcases spare_row e f hef with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · refine ⟨fun r => if r = rowOrder m f.val.1 then z * y⁻¹ else 1, ?_⟩
    intro c
    simp only [edgeLabel, label_twist, if_neg h₁.symm, if_neg h₂.symm, if_pos rfl,
      if_neg (edge_ne f).symm, one_mul, inv_one, mul_one, true_and]
    constructor
    · intro h
      rw [h]
      group
    · intro h
      exact mul_left_cancel (h.trans (show z = z * y⁻¹ * y by group))
  · refine ⟨fun r => if r = rowOrder m f.val.2 then z⁻¹ * y else 1, ?_⟩
    intro c
    simp only [edgeLabel, label_twist, if_neg h₁.symm, if_neg h₂.symm, if_pos rfl,
      if_neg (edge_ne f), one_mul, inv_one, mul_one, true_and]
    constructor
    · intro h
      rw [h]
      group
    · intro h
      exact mul_right_cancel (h.trans (show z = y * (z⁻¹ * y)⁻¹ by group))

abbrev Star (e : Edge m) (x : G) := {c : Col m G // edgeLabel e c = x}

theorem pair_uniform (e f : Edge m) (hef : e ≠ f) (x y z : G) :
    Nat.card {c : Star e x // edgeLabel f c.val = y} =
    Nat.card {c : Star e x // edgeLabel f c.val = z} := by
  obtain ⟨a, ha⟩ := change_label e f hef y z
  let t : Col m G ≃ Col m G :=
    { toFun := twist a
      invFun := twist (fun i => (a i)⁻¹)
      left_inv := twist_inverse a
      right_inv := fun c => by
        simpa only [inv_inv] using twist_inverse (fun i => (a i)⁻¹) c }
  let s : Star e x ≃ Star e x := t.subtypeEquiv fun c => by
    change edgeLabel e c = x ↔ edgeLabel e (twist a c) = x
    rw [(ha c).1]
  exact Nat.card_congr (s.subtypeEquiv fun c => (ha c.val).2)

theorem pair_degree [Fintype G] (e f : Edge m) (hef : e ≠ f) (x y : G) :
    Fintype.card G * Nat.card {c : Star e x // edgeLabel f c.val = y} =
      Fintype.card G ^ m := by
  classical
  have h : Nat.card (Star e x) = Fintype.card G ^ m :=
    (full_index m G).2 _ _ (edge_ne e) x
  rw [Nat.card_eq_fintype_card] at h
  exact (fiber_count (fun c : Star e x => edgeLabel f c.val) (pair_uniform e f hef x) y).symm.trans h

end DiffMat
