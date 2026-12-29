module

public import DiffMat.Definitions

/-! Theorem 1. Two necessary conditions requiring no lower bound on the order. -/
@[expose] public section

namespace DiffMat
universe u v
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}

theorem index_size [Fintype G] [Fintype C] {t : ℕ} (hM : HasIndex M t) :
    Fintype.card C = Fintype.card G * t := by
  classical
  let f : C → G := fun c => label (M c) (some none) none
  calc
    Fintype.card C = ∑ _c : C, (1 : ℕ) := by simp
    _ = ∑ g : G, ∑ _c : {c : C // f c = g}, (1 : ℕ) :=
      (Fintype.sum_fiberwise f (fun _ => (1 : ℕ))).symm
    _ = ∑ _g : G, t := by
      apply Finset.sum_congr rfl
      intro g _
      have h : Nat.card {c : C // f c = g} = t :=
        hM.2 (some none) none (by simp) g
      rw [Nat.card_eq_fintype_card] at h
      simpa using h
    _ = _ := by simp

variable [Fintype G]

theorem shift_card (m : ℕ) (G : Type u) [Fintype G] :
    Fintype.card (Shift m G) = Fintype.card G ^ m := by
  change Fintype.card (Fin m → G) = _
  rw [Fintype.card_fun, Fintype.card_fin]

/-- Theorem 1, capacity, irrespective of supply. -/
theorem capacity {t : ℕ} (hM : HasIndex M t) (hs : Simple M) :
    t ≤ Fintype.card G ^ m := by
  classical
  letI : Finite C := hM.1
  letI := Fintype.ofFinite C
  have h := Fintype.card_le_of_injective (fun c => normCol (M c)) hs
  change Fintype.card C ≤ Fintype.card (Shift m G × G) at h
  rw [index_size hM, Nat.mul_comm, Fintype.card_prod, shift_card] at h
  exact Nat.le_of_mul_le_mul_right h Fintype.card_pos

theorem pair_product [Fintype C] {t : ℕ} (hM : HasIndex M t)
    {A : Type*} [CommGroup A] (π : G →* A) (i j : Row m) (hij : i ≠ j) :
    (∏ c : C, π (label (M c) i j)) = (∏ x : G, π x) ^ t := by
  classical
  let f : C → G := fun c => label (M c) i j
  calc
    (∏ c : C, π (label (M c) i j)) =
        ∏ g : G, ∏ _c : {c : C // f c = g}, π g :=
      (Fintype.prod_fiberwise' f (fun g => π g)).symm
    _ = ∏ g : G, (π g) ^ t := by
      apply Finset.prod_congr rfl
      intro g _
      have h : Nat.card {c : C // f c = g} = t := hM.2 i j hij g
      rw [Nat.card_eq_fintype_card] at h
      rw [Finset.prod_const, Finset.card_univ, h]
    _ = _ := Finset.prod_pow _ _ _

/-- Theorem 1, necessity in every commutative image, including repetitions. -/
theorem charge {t : ℕ} (hm : 0 < m) (hM : HasIndex M t)
    {A : Type*} [CommGroup A] (π : G →* A) :
    (∏ x : G, π x) ^ t = 1 := by
  classical
  letI : Finite C := hM.1
  letI := Fintype.ofFinite C
  let i : Row m := some (some ⟨0, hm⟩)
  let j : Row m := some none
  let k : Row m := none
  let b := (∏ x : G, π x) ^ t
  have h : b * b = b := by
    calc
      b * b = (∏ c : C, π (label (M c) i j)) * (∏ c : C, π (label (M c) j k)) :=
        congrArg₂ (· * ·) (pair_product hM π i j (by simp [i, j])).symm
          (pair_product hM π j k (by simp [j, k])).symm
      _ = ∏ c : C, π (label (M c) i k) := by
        rw [← Finset.prod_mul_distrib]
        apply Finset.prod_congr rfl
        intro c _
        rw [← map_mul]
        congr 1
        simp only [label]
        group
      _ = b := pair_product hM π i k (by simp [i, k])
  exact mul_left_cancel (h.trans (mul_one b).symm)

/-- Theorem 1, the multiplicative form of t times the abelianized sum being zero. -/
theorem charge_abelianization {t : ℕ} (hm : 0 < m) (hM : HasIndex M t) :
    (∏ x : G, Group.Abelianization.of x) ^ t = 1 := by
  exact charge hm hM Group.Abelianization.of

end DiffMat
