module

public import DiffMat.Incidence

/-! Section 3. Balancing the remaining columns. -/
@[expose] public section

/-! Section 3. Exact pairwise independence of distinct tagged parts. -/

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
    simp only [edgeLabel, label_twist, ite_eq_right h₁.symm, ite_eq_right h₂.symm, ↓reduceIte,
      ite_eq_right (edge_ne f).symm, one_mul, inv_one, mul_one, true_and]
    constructor
    · intro h
      rw [h]
      group
    · intro h
      exact mul_left_cancel (h.trans (show z = z * y⁻¹ * y by group))
  · refine ⟨fun r => if r = rowOrder m f.val.2 then z⁻¹ * y else 1, ?_⟩
    intro c
    simp only [edgeLabel, label_twist, ite_eq_right h₁.symm, ite_eq_right h₂.symm, ↓reduceIte,
      ite_eq_right (edge_ne f), one_mul, inv_one, mul_one, true_and]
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

/-! The full incidence operator, normalized by the original degree. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section
variable {m : ℕ} {G : Type u} [Group G] [Fintype G]

def degree (m : ℕ) (G : Type u) [Fintype G] : ℝ := (Fintype.card G : ℝ) ^ m

theorem degree_pos (m : ℕ) (G : Type u) [Group G] [Fintype G] : 0 < degree m G := by
  unfold degree
  positivity

theorem star_size (e : Edge m) (x : G) :
    (Fintype.card (Star e x) : ℝ) = degree m G := by
  have h : Nat.card (Star e x) = Fintype.card G ^ m := (full_index m G).2 _ _ (edge_ne e) x
  rw [Nat.card_eq_fintype_card] at h
  rw [h, degree, Nat.cast_pow]

def avg (w : Col m G → ℝ) (e : Edge m) (x : G) : ℝ :=
  (∑ c : Star e x, w c.val) / degree m G

theorem avg_const (e : Edge m) (x : G) (a : ℝ) : avg (fun _ => a) e x = a := by
  simp only [avg, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, star_size]
  exact mul_div_cancel_left₀ a (degree_pos m G).ne'

theorem avg_sub (w z : Col m G → ℝ) (e : Edge m) (x : G) :
    avg (fun c => w c - z c) e x = avg w e x - avg z e x := by
  rw [avg, Finset.sum_sub_distrib, sub_div]
  rfl

theorem avg_total (w : Col m G → ℝ) (e : Edge m) :
    ∑ x : G, avg w e x = (∑ c, w c) / degree m G := by
  unfold avg
  rw [← Finset.sum_div]
  exact congrArg (· / degree m G) (Fintype.sum_fiberwise (edgeLabel e) w)

theorem avg_other (e f : Edge m) (hef : e ≠ f) (x : G) (v : G → ℝ) :
    avg (fun c => v (edgeLabel f c)) e x = (∑ y, v y) / Fintype.card G := by
  let p := fun c : Star e x => edgeLabel f c.val
  have h (y : G) : (Fintype.card G : ℝ) *
      (Fintype.card {c : Star e x // p c = y} : ℝ) = degree m G := by
    have hc := pair_degree e f hef x y
    rw [Nat.card_eq_fintype_card] at hc
    unfold degree
    exact_mod_cast hc
  unfold avg
  change (∑ c : Star e x, v (p c)) / degree m G = _
  rw [← Fintype.sum_fiberwise' p v]
  apply (div_eq_div_iff (degree_pos m G).ne' (by positivity)).mpr
  rw [Finset.sum_mul, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro y _
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← h y]
  ring

end
end DiffMat

/-! Section 3. The exact right inverse on full columns. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

abbrev Demand (m : ℕ) (G : Type u) := Edge m → G → ℝ

def firstEdge (m : ℕ) : Edge m :=
  ⟨(⟨0, by omega⟩, ⟨1, by omega⟩), by exact Nat.zero_lt_one⟩

def parts (m : ℕ) : ℝ := Fintype.card (Edge m)

theorem parts_one (m : ℕ) : 1 ≤ parts m := by
  have h : 0 < Fintype.card (Edge m) := Fintype.card_pos_iff.mpr ⟨firstEdge m⟩
  unfold parts
  exact_mod_cast h

variable {m : ℕ} {G : Type u} [Fintype G]

def Balanced (y : Demand m G) : Prop :=
  ∀ e, ∑ x, y e x = ∑ x, y (firstEdge m) x

def bar (y : Demand m G) : ℝ :=
  (∑ x, y (firstEdge m) x) / Fintype.card G

variable [Group G]

def restore (y : Demand m G) (c : Col m G) : ℝ :=
  (∑ e, y e (edgeLabel e c)) - (parts m - 1) * bar y

theorem avg_coordinate {y : Demand m G} (hy : Balanced y) (e f : Edge m) (x : G) :
    avg (fun c => y f (edgeLabel f c)) e x =
    (if f = e then y e x - bar y else 0) + bar y := by
  by_cases h : f = e
  · subst f
    rw [ite_eq_left rfl, sub_add_cancel]
    have he (c : Star e x) : edgeLabel e c.val = x := c.property
    unfold avg
    simp only [he, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, star_size]
    exact mul_div_cancel_left₀ _ (degree_pos m G).ne'
  · rw [ite_eq_right h, zero_add, avg_other e f (Ne.symm h), hy f, bar]

theorem avg_restore {y : Demand m G} (hy : Balanced y) : avg (restore y) = y := by
  funext e x
  unfold restore
  rw [avg_sub, avg_const]
  have h : avg (fun c => ∑ f, y f (edgeLabel f c)) e x =
      ∑ f, avg (fun c => y f (edgeLabel f c)) e x := by
    unfold avg
    rw [Finset.sum_comm, Finset.sum_div]
  rw [h]
  simp only [avg_coordinate hy, Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ↓reduceIte, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  unfold parts
  ring

theorem restore_bound {y : Demand m G} {b : ℝ} (hb : 0 ≤ b)
    (hy : ∀ e x, |y e x| ≤ b) (c : Col m G) :
    |restore y c| ≤ 2 * parts m * b := by
  have hbar : |bar y| ≤ b := by
    unfold bar
    rw [abs_div, abs_of_pos (by positivity : 0 < (Fintype.card G : ℝ))]
    apply (div_le_iff₀ (by positivity)).mpr
    calc
      _ ≤ ∑ x, |y (firstEdge m) x| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _ : G, b := Finset.sum_le_sum fun x _ => hy _ x
      _ = _ := by simp [mul_comm]
  have hs : |∑ e, y e (edgeLabel e c)| ≤ parts m * b := by
    calc
      _ ≤ ∑ e, |y e (edgeLabel e c)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _ : Edge m, b := Finset.sum_le_sum fun e _ => hy e _
      _ = _ := by simp [parts]
  have hp := parts_one m
  unfold restore
  refine (abs_sub _ _).trans ?_
  rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr hp)]
  have ht := mul_le_mul_of_nonneg_left hbar (sub_nonneg.mpr hp)
  linarith

end
end DiffMat

/-! The linear map on equal-total demands supported on the retained lists. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} [Fintype G]

abbrev Lists (m : ℕ) (G : Type u) := Edge m → Set G

def retained (L : Lists m G) : Submodule ℝ (Demand m G) where
  carrier := {y | Balanced y ∧ ∀ e x, x ∉ L e → y e x = 0}
  zero_mem' := by
    constructor
    · intro e
      simp
    · exact fun _ _ _ => rfl
  add_mem' := by
    intro y z hy hz
    constructor
    · intro e
      simp only [Pi.add_apply, Finset.sum_add_distrib, hy.1 e, hz.1 e]
    · intro e x hx
      simp only [Pi.add_apply, hy.2 e x hx, hz.2 e x hx, zero_add]
  smul_mem' := by
    intro r y hy
    constructor
    · intro e
      simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hy.1 e]
    · intro e x hx
      simp only [Pi.smul_apply, hy.2 e x hx, smul_zero]

variable [Group G] {L : Lists m G} {U : Set (Col m G)}

def Allowed (L : Lists m G) (U : Set (Col m G)) : Prop :=
  ∀ c ∈ U, ∀ e, edgeLabel e c ∈ L e

def mask (U : Set (Col m G)) (w : Col m G → ℝ) (c : Col m G) : ℝ :=
  if c ∈ U then w c else 0

theorem supported_avg (hU : Allowed L U) (w : Col m G → ℝ) :
    avg (mask U w) ∈ retained L := by
  constructor
  · intro e
    rw [avg_total, avg_total]
  · intro e x hx
    unfold avg
    have h (c : Star e x) : c.val ∉ U := by
      intro hc
      exact hx (c.property ▸ hU c.val hc e)
    have hz (c : Star e x) : mask U w c.val = 0 := ite_eq_right (h c)
    simp only [hz, Finset.sum_const_zero, zero_div]

theorem restore_add (y z : Demand m G) (c : Col m G) :
    restore (y + z) c = restore y c + restore z c := by
  simp only [restore, bar, Pi.add_apply, Finset.sum_add_distrib]
  ring

theorem restore_smul (r : ℝ) (y : Demand m G) (c : Col m G) :
    restore (r • y) c = r * restore y c := by
  simp only [restore, bar, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
  ring

/-- P I R on the finite-dimensional space of retained, equal-total demands. -/
def corrected (hU : Allowed L U) : retained L →ₗ[ℝ] retained L where
  toFun y := ⟨avg (mask U (restore y.val)), supported_avg hU _⟩
  map_add' := by
    intro y z
    apply Subtype.ext
    change avg (mask U (restore (y.val + z.val))) =
      avg (mask U (restore y.val)) + avg (mask U (restore z.val))
    funext e x
    have h (c : Col m G) : mask U (restore (y.val + z.val)) c =
        mask U (restore y.val) c + mask U (restore z.val) c := by
      by_cases hc : c ∈ U <;> simp [mask, hc, restore_add]
    simp only [avg, Pi.add_apply, h, Finset.sum_add_distrib, add_div]
  map_smul' := by
    intro r y
    apply Subtype.ext
    change avg (mask U (restore (r • y.val))) = r • avg (mask U (restore y.val))
    funext e x
    have h (c : Col m G) : mask U (restore (r • y.val)) c = r * mask U (restore y.val) c := by
      by_cases hc : c ∈ U <;> simp [mask, hc, restore_smul]
    simp only [avg, Pi.smul_apply, smul_eq_mul, h, ← Finset.mul_sum, mul_div_assoc]

end
end DiffMat

/-! The correction is invertible by finite-dimensional linear algebra. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} [Group G] [Fintype G]
variable {L : Lists m G} {U : Set (Col m G)} {θ : ℝ}

def missing (U : Set (Col m G)) (c : Col m G) : ℝ :=
  if c ∈ U then 0 else 1

/-- At each retained vertex, at most a fraction θ of its full star is missing. -/
def LossBound (L : Lists m G) (U : Set (Col m G)) (θ : ℝ) : Prop :=
  ∀ e x, x ∈ L e → avg (missing U) e x ≤ θ

theorem mask_error {b : ℝ} {w : Col m G → ℝ}
    (hw : ∀ c, |w c| ≤ b) (U : Set (Col m G)) (e : Edge m) (x : G) :
    |avg w e x - avg (mask U w) e x| ≤ b * avg (missing U) e x := by
  rw [← avg_sub, avg, avg, abs_div, abs_of_pos (degree_pos m G), ← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (degree_pos m G).le
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum ?_)
  intro c _
  by_cases hc : c.val ∈ U
  · simp [mask, missing, hc]
  · simpa [mask, missing, hc] using hw c.val

theorem correction_bound (hU : Allowed L U) (hl : LossBound L U θ)
    (hθ : 2 * parts m * θ < 1) (y : retained L) {b : ℝ} (hb : 0 ≤ b)
    (hy : ∀ e x, |(corrected hU y).val e x| ≤ b) :
    ∀ e x, |y.val e x| ≤ b / (1 - 2 * parts m * θ) := by
  let f : Edge m × G → ℝ := fun p => |y.val p.1 p.2|
  obtain ⟨⟨e, x⟩, _, hmax⟩ := Finset.exists_max_image Finset.univ f
    ⟨(firstEdge m, 1), Finset.mem_univ _⟩
  have h (i : Edge m) (a : G) : |y.val i a| ≤ |y.val e x| := hmax (i, a) (Finset.mem_univ _)
  intro i a
  apply (h i a).trans
  by_cases hx : x ∈ L e
  · have h₁ := mask_error (restore_bound (abs_nonneg _) h) U e x
    rw [avg_restore y.property.1] at h₁
    have hp := parts_one m
    have hn : 0 ≤ 2 * parts m * |y.val e x| := by
      have : 0 < parts m := by linarith
      positivity
    have h₂ := h₁.trans (mul_le_mul_of_nonneg_left (hl e x hx) hn)
    have h₃ : |avg (mask U (restore y.val)) e x| ≤ b := hy e x
    have h₄ := abs_add_le (y.val e x - avg (mask U (restore y.val)) e x)
      (avg (mask U (restore y.val)) e x)
    rw [sub_add_cancel] at h₄
    apply (le_div_iff₀ (sub_pos.mpr hθ)).mpr
    linarith
  · rw [y.property.2 e x hx, abs_zero]
    exact div_nonneg hb (sub_nonneg.mpr hθ.le)

theorem correction_bijective (hU : Allowed L U) (hl : LossBound L U θ)
    (hθ : 2 * parts m * θ < 1) : Function.Bijective (corrected hU) := by
  have hi : Function.Injective (corrected hU) := by
    intro u v huv
    let y := u - v
    have hy : corrected hU y = 0 := by rw [show y = u - v from rfl, map_sub, huv, sub_self]
    have hb : ∀ e x, |(corrected hU y).val e x| ≤ 0 := by
      rw [hy]
      simp
    have h := correction_bound hU hl hθ y le_rfl hb
    apply sub_eq_zero.mp
    apply Subtype.ext
    funext e x
    have he := h e x
    rw [zero_div, abs_nonpos_iff] at he
    exact he
  exact ⟨hi, LinearMap.injective_iff_surjective.mp hi⟩

end
end DiffMat

/-! Section 3. Balancing a mask with few missing columns at retained labels. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} [Group G] [Fintype G]
variable {L : Lists m G} {U : Set (Col m G)} {θ : ℝ}

def target (L : Lists m G) (e : Edge m) (x : G) : ℝ := if x ∈ L e then 1 else 0

omit [Group G] in
theorem target_retained {s : ℕ} (hs : ∀ e, Nat.card (L e) = s) :
    target L ∈ retained L := by
  have h (e : Edge m) : (∑ x, target L e x) = s := by
    have he := hs e
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype] at he
    unfold target
    rw [← Finset.sum_filter]
    simp only [Finset.sum_const, nsmul_eq_mul, mul_one, he]
  constructor
  · intro e
    rw [h, h]
  · exact fun _ _ hx => ite_eq_right hx

theorem defect_bound (hU : Allowed L U) (hl : LossBound L U θ) (hθ : 0 ≤ θ)
    (e : Edge m) (x : G) : |target L e x - avg (mask U (fun _ => 1)) e x| ≤ θ := by
  by_cases hx : x ∈ L e
  · have h := mask_error (w := fun _ : Col m G => 1) (b := 1) (by simp) U e x
    rw [avg_const, one_mul] at h
    rw [target, ite_eq_left hx]
    exact h.trans (hl e x hx)
  · rw [target, ite_eq_right hx, (supported_avg hU _).2 e x hx, sub_zero, abs_zero]
    exact hθ

/-- Unit conditional means on the retained labels and zero off the mask.
The allowed columns have relative error at most 2hθ/(1−2hθ). -/
theorem balance_mask {s : ℕ} (hs : ∀ e, Nat.card (L e) = s)
    (hU : Allowed L U) (hl : LossBound L U θ) (hθ : 0 ≤ θ)
    (ht : 2 * parts m * θ < 1) :
    ∃ w : Col m G → ℝ, avg w = target L ∧ (∀ c ∉ U, w c = 0) ∧
      ∀ c ∈ U, |w c - 1| ≤ 2 * parts m * θ / (1 - 2 * parts m * θ) := by
  let z : retained L := ⟨target L - avg (mask U (fun _ => 1)),
    (retained L).sub_mem (target_retained hs) (supported_avg hU _)⟩
  obtain ⟨y, hy⟩ := (correction_bijective hU hl ht).2 z
  have h : avg (mask U (restore y.val)) = target L - avg (mask U (fun _ => 1)) :=
    congrArg Subtype.val hy
  have hb : ∀ e x, |(corrected hU y).val e x| ≤ θ := by
    rw [hy]
    exact defect_bound hU hl hθ
  have hc := correction_bound hU hl ht y hθ hb
  refine ⟨fun c => mask U (restore y.val) c + mask U (fun _ => 1) c, ?_, ?_, ?_⟩
  · funext e x
    have he := congrFun (congrFun h e) x
    rw [Pi.sub_apply, Pi.sub_apply] at he
    rw [avg, Finset.sum_add_distrib, add_div]
    exact (sub_eq_iff_eq_add.mp he.symm).symm
  · intro c hc'
    simp [mask, hc']
  · intro c hc'
    simp only [mask, ite_eq_left hc', add_sub_cancel_right]
    rw [mul_div_assoc]
    exact restore_bound (div_nonneg hθ (sub_nonneg.mpr ht.le)) hc c

end
end DiffMat

/-! The scaled conclusion of Lemma 6 for an arbitrary retained incidence mask. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} [Group G] [Fintype G]
variable {L : Lists m G} {U : Set (Col m G)} {θ : ℝ}

def scale (m : ℕ) (G : Type u) [Fintype G] : ℝ :=
  Fintype.card G / degree m G

theorem scale_pos (m : ℕ) (G : Type u) [Group G] [Fintype G] : 0 < scale m G := by
  exact div_pos (by positivity) (degree_pos m G)

/-- Sum of the weights through two fixed labels in distinct parts. -/
def codegree (w : Col m G → ℝ) (e f : Edge m) (x y : G) : ℝ :=
  ∑ c : {c : Star e x // edgeLabel f c.val = y}, w c.val.val

theorem codegree_bound {w : Col m G → ℝ} (hw : ∀ c, w c ≤ scale m G * 2)
    (e f : Edge m) (hef : e ≠ f) (x y : G) : codegree w e f x y ≤ 2 := by
  let T := {c : Star e x // edgeLabel f c.val = y}
  have hc : (Fintype.card G : ℝ) * Fintype.card T = degree m G := by
    have h := pair_degree e f hef x y
    rw [Nat.card_eq_fintype_card] at h
    unfold degree
    exact_mod_cast h
  calc
    codegree w e f x y ≤ ∑ _c : T, scale m G * 2 := Finset.sum_le_sum fun c _ => hw c.val.val
    _ = (Fintype.card G * (Fintype.card T : ℝ)) / degree m G * 2 := by
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, scale]
      ring
    _ = 2 := by rw [hc, div_self (degree_pos m G).ne', one_mul]

/-- Lemma 6 with an explicit relative error bound. A retained vertex
loses at most a fraction θ of its incident columns to all exclusions combined. -/
theorem balance {s : ℕ} (hs : ∀ e, Nat.card (L e) = s)
    (hU : Allowed L U) (hl : LossBound L U θ) (hθ : 0 ≤ θ)
    (ht : 2 * parts m * θ < 1 / 4) :
    ∃ w : Col m G → ℝ, (∀ c ∉ U, w c = 0) ∧ (∀ c ∈ U, 0 < w c) ∧
      (∀ c ∈ U, |w c / scale m G - 1| ≤ 2 * parts m * θ / (1 - 2 * parts m * θ)) ∧
      (∀ e x, x ∈ L e → (∑ c : Star e x, w c.val) = Fintype.card G) ∧
      ∀ e f, e ≠ f → ∀ x y, codegree w e f x y ≤ 2 := by
  obtain ⟨a, ha, hz, he⟩ := balance_mask hs hU hl hθ (by linarith)
  have hsc := scale_pos m G
  have hb (c : Col m G) (hc : c ∈ U) : |a c - 1| < 1 := by
    apply (he c hc).trans_lt
    apply (div_lt_iff₀ (by linarith)).mpr
    linarith
  refine ⟨fun c => scale m G * a c, ?_, ?_, ?_, ?_, ?_⟩
  · intro c hc
    change scale m G * a c = 0
    rw [hz c hc, mul_zero]
  · intro c hc
    exact mul_pos hsc (by linarith [(abs_lt.mp (hb c hc)).1])
  · intro c hc
    rw [mul_div_cancel_left₀ _ hsc.ne']
    exact he c hc
  · intro e x hx
    have h := congrFun (congrFun ha e) x
    rw [avg, target, ite_eq_left hx, div_eq_iff (degree_pos m G).ne', one_mul] at h
    rw [← Finset.mul_sum, h, scale, div_mul_cancel₀ _ (degree_pos m G).ne']
  · apply codegree_bound
    intro c
    by_cases hc : c ∈ U
    · exact mul_le_mul_of_nonneg_left (by linarith [(abs_lt.mp (hb c hc)).2]) hsc.le
    · rw [hz c hc, mul_zero]
      positivity

end
end DiffMat

/-! Bounding the missing fraction by list loss and the local ban budget. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section
variable {m : ℕ} {G : Type u} [Group G] [Fintype G]
variable {L : Lists m G} {B : Set (Col m G)} {β : ℝ}

def available (L : Lists m G) (B : Set (Col m G)) : Set (Col m G) :=
  {c | c ∉ B ∧ ∀ e, edgeLabel e c ∈ L e}

def banned (B : Set (Col m G)) (c : Col m G) : ℝ :=
  if c ∈ B then 1 else 0

def LocalBan (B : Set (Col m G)) (β : ℝ) : Prop :=
  ∀ e x, avg (banned B) e x ≤ β

def otherLoss (L : Lists m G) (e f : Edge m) (c : Col m G) : ℝ :=
  if f = e then 0 else 1 - target L f (edgeLabel f c)

omit [Fintype G] in
theorem missing_le (L : Lists m G) (B : Set (Col m G)) (e : Edge m) (c : Col m G)
    (hc : edgeLabel e c ∈ L e) :
    missing (available L B) c ≤ banned B c + ∑ f, otherLoss L e f c := by
  have h (f : Edge m) : 0 ≤ otherLoss L e f c := by
    unfold otherLoss target
    split_ifs <;> norm_num
  have hn := Finset.sum_nonneg (s := Finset.univ) (fun f _ => h f)
  by_cases hb : c ∈ B
  · simp [missing, available, banned, hb, hn]
  by_cases hall : ∀ f, edgeLabel f c ∈ L f
  · have hu : c ∈ available L B := ⟨hb, hall⟩
    simpa only [missing, banned, ite_eq_left hu, ite_eq_right hb, zero_add] using hn
  have hu : c ∉ available L B := fun hmem => hall hmem.2
  push Not at hall
  obtain ⟨f, hf⟩ := hall
  have hne : f ≠ e := by
    rintro rfl
    exact hf hc
  have hl := Finset.single_le_sum (f := fun i => otherLoss L e i c)
    (fun i _ => h i) (Finset.mem_univ f)
  have he : otherLoss L e f c = 1 := by simp [otherLoss, hne, target, hf]
  rw [missing, ite_eq_right hu, banned, ite_eq_right hb, zero_add, ← he]
  exact hl

theorem avg_other_loss {s : ℕ} (hs : ∀ e, Nat.card (L e) = s)
    (e f : Edge m) (x : G) :
    avg (otherLoss L e f) e x =
      (1 - s / (Fintype.card G : ℝ)) - (if f = e then 1 - s / (Fintype.card G : ℝ) else 0) := by
  by_cases h : f = e
  · subst f
    simp [otherLoss, avg]
  · have he : (∑ y : G, target L f y) = s := by
      have hcard := hs f
      rw [Nat.card_eq_fintype_card, Fintype.card_subtype] at hcard
      unfold target
      rw [← Finset.sum_filter]
      simp only [Finset.sum_const, nsmul_eq_mul, mul_one, hcard]
    have hf : otherLoss L e f = fun c => 1 - target L f (edgeLabel f c) := by
      funext c
      exact ite_eq_right h
    rw [hf, ite_eq_right h, sub_zero]
    rw [avg_sub, avg_const, avg_other e f (Ne.symm h), he]

theorem loss_from_bans {s : ℕ} (hs : ∀ e, Nat.card (L e) = s) (hb : LocalBan B β) :
    LossBound L (available L B) ((parts m - 1) * (1 - s / (Fintype.card G : ℝ)) + β) := by
  intro e x hx
  calc
    _ ≤ avg (fun c => banned B c + ∑ f, otherLoss L e f c) e x := by
      unfold avg
      apply div_le_div_of_nonneg_right _ (degree_pos m G).le
      apply Finset.sum_le_sum
      intro c _
      exact missing_le L B e c.val (by rw [c.property]; exact hx)
    _ = avg (banned B) e x + ∑ f, avg (otherLoss L e f) e x := by
      unfold avg
      rw [Finset.sum_add_distrib, add_div]
      congr 1
      rw [Finset.sum_comm, Finset.sum_div]
    _ ≤ β + ∑ f, avg (otherLoss L e f) e x := add_le_add (hb e x) le_rfl
    _ = _ := by
      simp only [avg_other_loss hs, Finset.sum_sub_distrib, Finset.sum_const,
        Finset.card_univ, nsmul_eq_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      unfold parts
      ring

end
end DiffMat

/-! Lemma 6 in terms of list sizes and local bans. -/

namespace DiffMat
universe u
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} [Group G] [Fintype G]
variable {L : Lists m G} {B : Set (Col m G)} {ε β : ℝ}

def loss (m n s : ℕ) (β : ℝ) : ℝ :=
  (parts m - 1) * (1 - s / (n : ℝ)) + β

theorem loss_small {n s : ℕ} (hn : 0 < n) (hs : s ≤ n)
    (hε : 0 ≤ ε) (hβ : 0 ≤ β) (hβε : β ≤ ε)
    (hl : (1 - 2 * ε) * n ≤ (s : ℝ))
    (ht : 16 * parts m ^ 2 * ε < 1) :
    0 ≤ loss m n s β ∧ 2 * parts m * loss m n s β < 1 / 4 := by
  have hp := parts_one m
  have hpn : 0 < parts m := by linarith
  have hnp : 0 < (n : ℝ) := by exact_mod_cast hn
  have ha : (s : ℝ) / n ≤ 1 := (div_le_one hnp).mpr (by exact_mod_cast hs)
  have hb := (le_div_iff₀ hnp).mpr hl
  unfold loss
  constructor
  · exact add_nonneg (mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr ha)) hβ
  · have h : (parts m - 1) * (1 - (s : ℝ) / n) + β ≤ 2 * parts m * ε := by
      have hu := mul_le_mul_of_nonneg_left
        (show 1 - (s : ℝ) / n ≤ 2 * ε by linarith) (sub_nonneg.mpr hp)
      linarith
    have hd := mul_le_mul_of_nonneg_left h (show 0 ≤ 2 * parts m by positivity)
    linarith

/-- The paper's ε = 1/(10⁴(H+h³)) satisfies the numerical condition for
any nonnegative H. Here h counts the oriented representatives of row pairs. -/
theorem paper_epsilon (m : ℕ) {H : ℝ} (hH : 0 ≤ H) :
    0 ≤ 1 / (10 ^ 4 * (H + parts m ^ 3)) ∧
    16 * parts m ^ 2 * (1 / (10 ^ 4 * (H + parts m ^ 3))) < 1 := by
  have hp := parts_one m
  have hpos : 0 < parts m := by linarith
  have hsq : 0 < parts m ^ 2 := by positivity
  have hcube : parts m ^ 2 ≤ parts m ^ 3 := by
    rw [show parts m ^ 3 = parts m ^ 2 * parts m from pow_succ _ 2]
    exact le_mul_of_one_le_right hsq.le hp
  constructor
  · positivity
  · rw [← mul_div_assoc]
    apply (div_lt_iff₀ (by positivity)).mpr
    linarith

/-- Lemma 6. The numerical smallness assumption is weaker than the paper's
choice of ε. The local ban fraction β can be less than ε. -/
theorem balance_lists {s : ℕ} (hs : ∀ e, Nat.card (L e) = s)
    (hb : LocalBan B β) (hε : 0 ≤ ε) (hβ : 0 ≤ β) (hβε : β ≤ ε)
    (hl : (1 - 2 * ε) * Fintype.card G ≤ (s : ℝ))
    (ht : 16 * parts m ^ 2 * ε < 1) :
    ∃ w : Col m G → ℝ, (∀ c ∉ available L B, w c = 0) ∧
      (∀ c ∈ available L B, 0 < w c) ∧
      (∀ c ∈ available L B, |w c / scale m G - 1| ≤
        2 * parts m * loss m (Fintype.card G) s β /
          (1 - 2 * parts m * loss m (Fintype.card G) s β)) ∧
      (∀ e x, x ∈ L e → (∑ c : Star e x, w c.val) = Fintype.card G) ∧
      ∀ e f, e ≠ f → ∀ x y, codegree w e f x y ≤ 2 := by
  have hsn : s ≤ Fintype.card G := by
    rw [← hs (firstEdge m), Nat.card_eq_fintype_card]
    exact Fintype.card_le_of_injective Subtype.val Subtype.val_injective
  have h := loss_small Fintype.card_pos hsn hε hβ hβε hl ht
  exact balance hs (fun _ hc => hc.2) (loss_from_bans hs hb) h.1 h.2

end
end DiffMat
