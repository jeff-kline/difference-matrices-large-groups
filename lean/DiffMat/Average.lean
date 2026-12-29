module

public import DiffMat.Edges

/-! The full incidence operator, normalized by the original degree. -/
@[expose] public section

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
