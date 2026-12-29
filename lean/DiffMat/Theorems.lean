module

public import DiffMat.Definitions

/-! Finite conclusions from Section 2. No assertion of asymptotic supply. -/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}

theorem label_reverse (c : Row m → G) (i j : Row m) :
    label c j i = (label c i j)⁻¹ := by
  sorry

theorem label_normalize (c : Row m → G) (i j : Row m) :
    label (readCol (normCol c)) i j = label c i j := by
  sorry

theorem normCol_eq_iff (c d : Row m → G) :
    normCol c = normCol d ↔ ∃ r : G, ∀ i, c i = d i * r := by
  sorry

/-- Section 2. All shifts together give each possible normalized column once. -/
theorem shift_partition (hM : HasIndex M 1) :
    Function.Bijective (fun p : Shift m G × C => normCol (shifted p.1 (M p.2))) := by
  sorry

/-- Section 2. Every subfamily of blocks is simple and has the claimed index. -/
theorem blocks_correct (hM : HasIndex M 1) (S : Finset (Shift m G)) :
    Simple (blocks M S) ∧ HasIndex (blocks M S) S.card := by
  sorry

variable [Fintype G]

/-- Theorem 1, capacity, irrespective of supply. -/
theorem capacity {t : ℕ} (hM : HasIndex M t) (hs : Simple M) :
    t ≤ Fintype.card G ^ m := by
  sorry

/-- Theorem 1, necessity in every commutative image, including repetitions. -/
theorem charge {t : ℕ} (hm : 0 < m) (hM : HasIndex M t)
    {A : Type*} [CommGroup A] (π : G →* A) :
    (∏ x : G, π x) ^ t = 1 := by
  sorry

/-- Theorem 1, the multiplicative form of t times the abelianized sum being zero. -/
theorem charge_abelianization {t : ℕ} (hm : 0 < m) (hM : HasIndex M t) :
    (∏ x : G, Group.Abelianization.of x) ^ t = 1 := by
  sorry

/-- Theorem 1 on the index-one side, given one input array. -/
theorem simple_spectrum (hM : HasIndex M 1) (t : ℕ) :
    ExistsSimple m G t ↔ t ≤ Fintype.card G ^ m := by
  sorry

end DiffMat
