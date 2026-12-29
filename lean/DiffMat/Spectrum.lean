module

public import DiffMat.Iteration
public import DiffMat.Criteria

/-! The simple existence criterion at every index, conditional on finite
instances of Theorems 3 and 4. No counting assertion is made here. -/
@[expose] public section

namespace DiffMat
universe u v
open scoped Classical

abbrev Counts (m : ℕ) (G : Type u) := Edge m → G → ℕ

variable {m : ℕ} {G : Type u} [Group G]

/-- The indicator of a set of normalized columns has the given incidence counts. -/
def Realizes (S : Set (Col m G)) (y : Counts m G) : Prop :=
  ∀ e x, Nat.card {c : S // edgeLabel e c.val = x} = y e x

/-- A single orientation per edge suffices in the definition of the index. -/
theorem constant_index {S : Set (Col m G)} [Fintype G] {t : ℕ}
    (h : Realizes S (fun _ _ => t)) : HasIndex (fun c : S => readCol c.val) t := by
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  obtain ⟨a, rfl⟩ := (rowOrder m).surjective i
  obtain ⟨b, rfl⟩ := (rowOrder m).surjective j
  have hab : a ≠ b := fun he => hij (congrArg (rowOrder m) he)
  rcases lt_or_gt_of_ne hab with hlt | hgt
  · exact h ⟨(a, b), hlt⟩ g
  · refine Eq.trans ?_ (h ⟨(b, a), hgt⟩ g⁻¹)
    apply Nat.card_congr
    apply Equiv.subtypeEquiv (Equiv.refl S)
    intro c
    change label (readCol c.val) (rowOrder m a) (rowOrder m b) = g ↔
      label (readCol c.val) (rowOrder m b) (rowOrder m a) = g⁻¹
    rw [label_reverse _ (rowOrder m a) (rowOrder m b), inv_inj]

variable [Fintype G]

/-- Equal totals in the parts, and abelianized products given by row potentials. -/
def CompatibleCounts (y : Counts m G) : Prop :=
  (∀ e f, ∑ x, y e x = ∑ x, y f x) ∧
  ∃ a : Row m → Group.Abelianization G, ∀ e : Edge m,
    (∏ x : G, Group.Abelianization.of x ^ y e x) =
      a (rowOrder m e.val.1) * (a (rowOrder m e.val.2))⁻¹

/-- The no-discard existence clause of Theorem 3, with margin α.
The hypothesis applies to every compatible demand with a simultaneous
fractional realization. In the paper α is the inverse 64th root of the degree. -/
def InteriorSupply (m : ℕ) (G : Type u) [Group G] [Fintype G] (α : ℝ) : Prop :=
  ∀ y : Counts m G, CompatibleCounts y →
    ∀ f : Col m G → ℝ, (∀ c, α ≤ f c ∧ f c ≤ 1 - α) →
    (∀ e x, (∑ c : Star e x, f c.val) = (y e x : ℝ)) →
    ∃ S : Set (Col m G), Realizes S y

theorem constant_compatible {t : ℕ} (ht : Even t ∨ HallPaige G) :
    CompatibleCounts (m := m) (G := G) (fun _ _ => t) := by
  refine ⟨fun _ _ => rfl, fun _ => 1, ?_⟩
  intro e
  rw [Finset.prod_pow, inv_one, mul_one, product_power, hall_paige_iff]
  exact ht

theorem constant_fraction (t : ℕ) (e : Edge m) (x : G) :
    (∑ _c : Star e x, (t : ℝ) / degree m G) = t := by
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, star_size,
    ← mul_div_assoc, mul_div_cancel_left₀ _ (degree_pos m G).ne']

/-- A constant fractional choice supplies every interior admissible index. -/
theorem simple_middle {α : ℝ} (supply : InteriorSupply m G α)
    (t : ℕ) (ht : Even t ∨ HallPaige G)
    (lo : α * degree m G ≤ t) (hi : (t : ℝ) ≤ (1 - α) * degree m G) :
    ExistsSimple m G t := by
  have hb : α ≤ (t : ℝ) / degree m G ∧ (t : ℝ) / degree m G ≤ 1 - α :=
    ⟨(le_div_iff₀ (degree_pos m G)).mpr lo, (div_le_iff₀ (degree_pos m G)).mpr hi⟩
  obtain ⟨S, hS⟩ := supply (fun _ _ => t) (constant_compatible ht)
    (fun _ => (t : ℝ) / degree m G) (fun _ => hb) (constant_fraction t)
  exact ⟨S, constant_index hS⟩

/-- Both restrictions on the simple index hold without supply hypotheses. -/
theorem simple_necessary (hm : 0 < m) {t : ℕ} (h : ExistsSimple m G t) :
    t ≤ Fintype.card G ^ m ∧ (Even t ∨ HallPaige G) := by
  obtain ⟨S, hS⟩ := h
  refine ⟨capacity hS ?_, parity_necessary hm hS⟩
  intro x y he
  change normCol (readCol x.val) = normCol (readCol y.val) at he
  rw [norm_read, norm_read] at he
  exact Subtype.ext he

/-- Theorem 1, existence only. Use Theorem 4 for full lists over G and
for full lists with bans over G × K at order 2n. Theorem 3 is used only
in the middle range and with no discards. Besides the two supply theorems,
the large-order argument must ensure α ≤ ε so the ranges overlap. -/
theorem all_simple_indices {K : Type v} [Group K] [Fintype K]
    {α ε : ℝ} (hK : Fintype.card K = 2) (hm : 0 < m)
    (base : ListPrinciple 0 (∅ : Set (Col m G)))
    (lifted : BannedSupply m (G × K) ε)
    (middle : InteriorSupply m G α) (overlap : α ≤ ε) (t : ℕ) :
    ExistsSimple m G t ↔ t ≤ Fintype.card G ^ m ∧ (Even t ∨ HallPaige G) := by
  refine ⟨simple_necessary hm, ?_⟩
  rintro ⟨ht, ha⟩
  by_cases hp : HallPaige G
  · exact (simple_sylow hm base hp t).mpr ht
  have hn : Even (Fintype.card G) := by
    by_contra ho
    exact hp ((hall_paige_iff G).mp (product_trivial_of_odd Group.Abelianization.of ho))
  have he := ha.resolve_right hp
  have hd := (parity_necessary hm (full_index m G)).resolve_right hp
  have hb := mul_le_mul_of_nonneg_right overlap (degree_pos m G).le
  by_cases lo : α * degree m G ≤ t
  · by_cases hi : (t : ℝ) ≤ (1 - α) * degree m G
    · exact simple_middle middle t ha lo hi
    · have hdiff : Even (Fintype.card G ^ m - t) := by
        rw [even_iff_two_dvd] at he hd ⊢
        omega
      have hr : ((Fintype.card G ^ m - t : ℕ) : ℝ) ≤ ε * degree m G + 2 := by
        rw [Nat.cast_sub ht, Nat.cast_pow, ← degree]
        linarith
      have hh := (even_tail lifted hK hm hn _ hdiff hr).2
      rwa [Nat.sub_sub_self ht] at hh
  · exact (even_tail lifted hK hm hn t he (by linarith)).1

end DiffMat
