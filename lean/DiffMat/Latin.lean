module

public import DiffMat.Basic

/-! Applications of a single index-one matrix. -/
@[expose] public section

namespace DiffMat
universe u v

variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}

/-- One square for each non-anchor row, with rows indexed by the columns of M. -/
def square (M : C → Row m → G) (i : Option (Fin m)) (c : C) (g : G) : G :=
  label (M c) (some i) none * g

theorem latin (hM : HasIndex M 1) (i : Option (Fin m)) :
    (∀ c, Function.Bijective (square M i c)) ∧
    (∀ g, Function.Bijective (fun c => square M i c g)) := by
  constructor
  · intro c
    exact (Equiv.mulLeft (label (M c) (some i) none)).bijective
  · intro g
    exact (Equiv.mulRight g).bijective.comp (one_label_bijective hM (some i) none (by simp))

theorem square_ratio (M : C → Row m → G) (i j : Option (Fin m)) (c : C) (g : G) :
    square M i c g * (square M j c g)⁻¹ = label (M c) (some i) (some j) := by
  simp only [square, label]
  group

/-- Every ordered pair of symbols occurs in exactly one cell. -/
theorem orthogonal (hM : HasIndex M 1) (i j : Option (Fin m)) (hij : i ≠ j) :
    Function.Bijective (fun p : C × G => (square M i p.1 p.2, square M j p.1 p.2)) := by
  have hb := one_label_bijective hM (some i) (some j) (by simpa using hij)
  constructor
  · rintro ⟨c, g⟩ ⟨d, h⟩ e
    change (square M i c g, square M j c g) = (square M i d h, square M j d h) at e
    obtain ⟨hi, hj⟩ := Prod.mk.inj e
    have hcd : c = d := by
      apply hb.1
      change label (M c) (some i) (some j) = label (M d) (some i) (some j)
      rw [← square_ratio M i j c g, ← square_ratio M i j d h, hi, hj]
    subst d
    exact Prod.ext rfl (((latin hM i).1 c).1 hi)
  · rintro ⟨x, y⟩
    obtain ⟨c, hc⟩ := hb.2 (x * y⁻¹)
    obtain ⟨g, hg⟩ := ((latin hM j).1 c).2 y
    have hx := (square_ratio M i j c g).trans hc
    rw [hg] at hx
    exact ⟨(c, g), Prod.ext (mul_right_cancel hx) hg⟩

/-- Section 13. Invert the normalized rows and use the pivot as argument.
Each movable row gives a permutation, its quotient by the argument is a
permutation, and the same holds for every distinct pair of these maps. -/
theorem orthomorphisms (hM : HasIndex M 1) :
    ∃ f : Fin m → G → G, (∀ i, Function.Bijective (f i)) ∧
      (∀ i, Function.Bijective (fun x => x⁻¹ * f i x)) ∧
      ∀ i j, i ≠ j → Function.Bijective (fun x => (f i x)⁻¹ * f j x) := by
  classical
  let q := fun (i : Option (Fin m)) (c : C) => (label (M c) (some i) none)⁻¹
  have hq (i : Option (Fin m)) : Function.Bijective (q i) :=
    (Equiv.inv G).bijective.comp (one_label_bijective hM (some i) none (by simp))
  let e := Equiv.ofBijective (q none) (hq none)
  have ratio (i j : Option (Fin m)) (hij : i ≠ j) :
      Function.Bijective (fun x => (q i (e.symm x))⁻¹ * q j (e.symm x)) := by
    have h := (one_label_bijective hM (some i) (some j) (by simpa using hij)).comp
      e.symm.bijective
    have he : (fun x => (q i (e.symm x))⁻¹ * q j (e.symm x)) =
        (fun c => label (M c) (some i) (some j)) ∘ e.symm := by
      funext x
      simp only [q, label, Function.comp_apply]
      group
    rw [he]
    exact h
  refine ⟨fun i x => q (some i) (e.symm x), fun i => (hq (some i)).comp e.symm.bijective,
    ?_, fun i j hij => ratio (some i) (some j) (by simpa using hij)⟩
  intro i
  have he (x : G) : q none (e.symm x) = x := e.apply_symm_apply x
  simpa only [he] using ratio none (some i) (by simp)

end DiffMat
