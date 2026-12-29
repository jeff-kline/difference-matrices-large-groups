module

public import DiffMat.Theorems

/-! Uniform incidence for the complete column space, with no supply hypothesis. -/
@[expose] public section

namespace DiffMat
universe u v

variable {m : ℕ} {G : Type u} [Group G]

/-- Left multiply each row independently, then renormalize. -/
def twist (a : Row m → G) (c : Col m G) : Col m G :=
  normCol (fun i => a i * readCol c i)

theorem twist_inverse (a : Row m → G) (c : Col m G) :
    twist (fun r => (a r)⁻¹) (twist a c) = c := by
  calc
    _ = normCol (readCol c) := by
      apply (normCol_eq_iff _ _).mpr
      refine ⟨(a none * readCol c none)⁻¹, ?_⟩
      intro r
      change (a r)⁻¹ * readCol (twist a c) r = _
      rw [twist, read_norm]
      group
    _ = c := norm_read c

theorem label_twist (a : Row m → G) (c : Col m G) (i j : Row m) :
    label (readCol (twist a c)) i j =
      a i * label (readCol c) i j * (a j)⁻¹ := by
  rw [twist, label_normalize]
  simp only [label]
  group

/-- The number of preimages of each label is constant on a given pair. -/
theorem uniform_fibers (i j : Row m) (hij : i ≠ j) (x y : G) :
    Nat.card {c : Col m G // label (readCol c) i j = x} =
    Nat.card {c : Col m G // label (readCol c) i j = y} := by
  classical
  let a : Row m → G := fun r => if r = i then y * x⁻¹ else 1
  let b : Row m → G := fun r => (a r)⁻¹
  have hi : a i = y * x⁻¹ := by simp [a]
  have hj : a j = 1 := by simp [a, hij.symm]
  apply Nat.card_congr
  exact
    { toFun := fun c => ⟨twist a c.val, by
        rw [label_twist, c.property, hi, hj]
        group⟩
      invFun := fun c => ⟨twist b c.val, by
        rw [label_twist, c.property]
        dsimp only [b]
        rw [hi, hj]
        group⟩
      left_inv := fun c => Subtype.ext (twist_inverse a c.val)
      right_inv := fun c => Subtype.ext (by
        have h := twist_inverse b c.val
        simp only [b, inv_inv] at h
        exact h) }

omit [Group G] in
theorem fiber_count {C : Type v} [Fintype C] [Fintype G] (f : C → G)
    (h : ∀ x y, Nat.card {c // f c = x} = Nat.card {c // f c = y}) (g : G) :
    Fintype.card C = Fintype.card G * Nat.card {c // f c = g} := by
  classical
  calc
    Fintype.card C = ∑ _c : C, (1 : ℕ) := by simp
    _ = ∑ x : G, ∑ _c : {c : C // f c = x}, (1 : ℕ) :=
      (Fintype.sum_fiberwise f (fun _ => (1 : ℕ))).symm
    _ = ∑ _x : G, Nat.card {c // f c = g} := by
      apply Finset.sum_congr rfl
      intro x _
      rw [← h x g, Nat.card_eq_fintype_card]
      simp
    _ = _ := by simp

/-- Each tagged label has degree n^m, even when index one is impossible. -/
theorem full_index (m : ℕ) (G : Type u) [Group G] [Fintype G] :
    HasIndex (readCol (m := m) (G := G)) (Fintype.card G ^ m) := by
  classical
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  have h := fiber_count (fun c : Col m G => label (readCol c) i j)
    (uniform_fibers i j hij) g
  change Fintype.card (Shift m G × G) = _ at h
  rw [Fintype.card_prod, shift_card, Nat.mul_comm] at h
  exact Nat.eq_of_mul_eq_mul_left Fintype.card_pos h.symm

end DiffMat
