module

public import DiffMat.Projection
public import DiffMat.Balancing

/-! Iterating the projection with local bans.

Theorem 4 over the product group supplies a fresh index-one array at
each step. A ban on a projected column excludes all its lifts. At a
specified label the excluded fraction is exactly the old index divided
by the degree in the base group.
-/
@[expose] public section

namespace DiffMat
universe u v
open scoped Classical
noncomputable section

variable {m : ℕ} {G : Type u} {K : Type v}

def firstCol (c : Col m (G × K)) : Col m G :=
  (fun i => (c.1 i).1, c.2.1)

def secondCol (c : Col m (G × K)) : Col m K :=
  (fun i => (c.1 i).2, c.2.2)

def splitCol (m : ℕ) (G : Type u) (K : Type v) :
    Col m (G × K) ≃ Col m G × Col m K where
  toFun c := (firstCol c, secondCol c)
  invFun p := (fun i => (p.1.1 i, p.2.1 i), (p.1.2, p.2.2))
  left_inv _ := rfl
  right_inv _ := rfl

variable [Group G] [Group K]

theorem read_first (c : Col m (G × K)) (i : Row m) :
    readCol (firstCol c) i = (readCol c i).1 := by
  rcases i with _ | (_ | i) <;> rfl

theorem read_second (c : Col m (G × K)) (i : Row m) :
    readCol (secondCol c) i = (readCol c i).2 := by
  rcases i with _ | (_ | i) <;> rfl

theorem label_split (e : Edge m) (c : Col m (G × K)) :
    (edgeLabel e (firstCol c), edgeLabel e (secondCol c)) = edgeLabel e c := by
  simp only [edgeLabel, label, read_first, read_second]
  rfl

def splitStar (e : Edge m) (x : G) (y : K) :
    Star e (x, y) ≃ Star e x × Star e y where
  toFun c := by
    have h := (label_split e c.val).trans c.property
    exact (⟨firstCol c.val, (Prod.mk.inj h).1⟩, ⟨secondCol c.val, (Prod.mk.inj h).2⟩)
  invFun p := ⟨(splitCol m G K).symm (p.1.val, p.2.val), by
    rw [← label_split]
    exact Prod.ext p.1.property p.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

variable [Fintype G]

omit [Group G] in
/-- The index on a pair is the sum of the set indicator over its full fiber. -/
theorem fiber_sum (S : Set (Col m G)) (p : Col m G → Prop) :
    (∑ c : {c // p c}, if c.val ∈ S then (1 : ℕ) else 0) =
      Nat.card {c : S // p c.val} := by
  rw [set_fiber_card, Nat.card_eq_fintype_card, Fintype.card_subtype, ← Finset.sum_filter]
  simp

theorem union_index {S T : Set (Col m G)} {s t : ℕ}
    (hS : HasIndex (fun c : S => readCol c.val) s)
    (hT : HasIndex (fun c : T => readCol c.val) t) (hd : Disjoint S T) :
    HasIndex (fun c : ↥(S ∪ T) => readCol c.val) (s + t) := by
  refine ⟨inferInstance, ?_⟩
  intro i j hij g
  let p := fun c : Col m G => label (readCol c) i j = g
  have hs := (fiber_sum S p).trans (hS.2 i j hij g)
  have ht := (fiber_sum T p).trans (hT.2 i j hij g)
  refine (fiber_sum (S ∪ T) p).symm.trans ?_
  rw [← hs, ← ht, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro c _
  by_cases hc : c.val ∈ S
  · have hn : c.val ∉ T := Set.disjoint_left.mp hd hc
    simp [hc, hn]
  · simp [hc]

theorem banned_sum {S : Set (Col m G)} {s : ℕ}
    (hS : HasIndex (fun c : S => readCol c.val) s) (e : Edge m) (x : G) :
    (∑ c : Star e x, banned S c.val) = s := by
  have h := (fiber_sum S (fun c => edgeLabel e c = x)).trans
    (hS.2 _ _ (edge_ne e) x)
  have hc := congrArg (fun a : ℕ => (a : ℝ)) h
  change (↑(∑ c : Star e x, if c.val ∈ S then (1 : ℕ) else 0) : ℝ) = s at hc
  rw [Nat.cast_sum] at hc
  refine Eq.trans ?_ hc
  apply Finset.sum_congr rfl
  intro c _
  by_cases hp : c.val ∈ S <;> simp [banned, hp]

theorem avg_equiv {X : Type*} [Fintype X] (w : Col m G → ℝ)
    (e : Edge m) (x : G) (a : Star e x ≃ X) (v : X → ℝ)
    (h : ∀ c : Star e x, w c.val = v (a c)) :
    avg w e x = (∑ i, v i) / degree m G := by
  unfold avg
  rw [Fintype.sum_equiv a (fun c => w c.val) v h]

variable [Fintype K]


/-- Ban all lifts of all previously used normalized columns. -/
def liftBan (K : Type v) (S : Set (Col m G)) : Set (Col m (G × K)) :=
  {c | firstCol c ∈ S}

theorem lift_ban_fraction {S : Set (Col m G)} {s : ℕ}
    (hS : HasIndex (fun c : S => readCol c.val) s) (e : Edge m) (x : G) (y : K) :
    avg (banned (liftBan K S)) e (x, y) = s / degree m G := by
  have hd : degree m (G × K) = degree m G * degree m K := by
    rw [degree, degree, degree, Fintype.card_prod, Nat.cast_mul, mul_pow]
  rw [avg_equiv (banned (liftBan K S)) e (x, y) (splitStar e x y) (fun p => banned S p.1.val) (fun _ => rfl),
    Fintype.sum_prod_type, hd]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, star_size,
    ← Finset.mul_sum, banned_sum hS]
  rw [mul_comm (degree m K), mul_div_mul_right _ _ (degree_pos m K).ne']

theorem lift_ban {S : Set (Col m G)} {s : ℕ} {ε : ℝ}
    (hS : HasIndex (fun c : S => readCol c.val) s) (hs : (s : ℝ) ≤ ε * degree m G) :
    LocalBan (liftBan K S) ε := by
  rintro e ⟨x, y⟩
  rw [lift_ban_fraction hS]
  exact (div_le_iff₀ (degree_pos m G)).mpr hs

/-- Full lists and no prescriptions. Retain avoidance in the conclusion. -/
theorem one_avoiding {B : Set (Col m G)} (supply : ListPrinciple 0 B)
    (hσ : (∏ g : G, Group.Abelianization.of g) = 1) :
    ∃ T : Set (Col m G), Disjoint T B ∧ HasIndex (fun c : T => readCol c.val) 1 := by
  let X := fun (_ _ : Row m) => (Finset.univ : Finset G)
  have hc : Coherent X := by
    intro i j _ g
    simp [X]
  have hx : CompatibleLists X (Fintype.card G) := by
    constructor
    · intro i j _
      exact Finset.card_univ
    · refine ⟨fun _ => 1, ?_⟩
      intro i j _
      simpa only [X, inv_one, mul_one] using hσ
  obtain ⟨T, hd, ht⟩ := supply X _ (Nat.sub_zero _).le hc hx
  refine ⟨T, hd, index_one_of_bijective ?_⟩
  intro i j hij
  exact ⟨ht.1 i j hij, fun g => (ht.2 i j hij g).mp (Finset.mem_univ g)⟩

/-- The full-list instance of Theorem 4 for every ban within the local budget. -/
def BannedSupply (m : ℕ) (G : Type u) [Group G] [Fintype G] (ε : ℝ) : Prop :=
  ∀ B : Set (Col m G), LocalBan B ε → ListPrinciple 0 B

theorem extend_two {ε : ℝ} (supply : BannedSupply m (G × K) ε)
    (hK : Fintype.card K = 2) (hm : 0 < m) (hn : Even (Fintype.card G))
    {S : Set (Col m G)} {s : ℕ} (hS : HasIndex (fun c : S => readCol c.val) s)
    (hs : (s : ℝ) ≤ ε * degree m G) :
    ∃ U : Set (Col m G), S ⊆ U ∧ HasIndex (fun c : U => readCol c.val) (s + 2) := by
  have hk : Even (Fintype.card K) := hK.symm ▸ even_two
  obtain ⟨T, hd, ht⟩ := one_avoiding (supply (liftBan K S) (lift_ban hS hs))
    (product_even_factors Group.Abelianization.of hn hk)
  let M := fun c : T => readCol c.val
  let P := fun (c : T) (r : Row m) => (M c r).1
  let f := fun c : T => normCol (P c)
  have hi : Function.Injective f := projection_simple ht (by omega)
  let e : T ≃ Set.range f := Equiv.ofInjective f hi
  have hp : HasIndex (fun c : Set.range f => readCol c.val) 2 := by
    rw [← hK]
    exact index_transport (project_one ht) e (fun _ => rfl)
  have hdis : Disjoint S (Set.range f) := by
    apply Set.disjoint_left.mpr
    rintro _ hx ⟨c, rfl⟩
    have he : f c = firstCol c.val := by
      have hr : P c = readCol (firstCol c.val) := funext fun i => (read_first c.val i).symm
      change normCol (P c) = _
      rw [hr, norm_read]
    rw [he] at hx
    exact Set.disjoint_left.mp hd c.property hx
  exact ⟨S ∪ Set.range f, Set.subset_union_left, union_index hS hp hdis⟩

/-- The local bound is checked before the last step, hence the extra two. -/
theorem even_tail {ε : ℝ} (supply : BannedSupply m (G × K) ε)
    (hK : Fintype.card K = 2) (hm : 0 < m) (hn : Even (Fintype.card G))
    (t : ℕ) (ht : Even t) (hb : (t : ℝ) ≤ ε * degree m G + 2) :
    ExistsSimple m G t ∧ ExistsSimple m G (Fintype.card G ^ m - t) := by
  obtain ⟨q, rfl⟩ := ht
  suffices hp : ExistsSimple m G (q + q) by
    obtain ⟨S, hS⟩ := hp
    exact ⟨⟨S, hS⟩, ⟨Sᶜ, complement_index hS⟩⟩
  induction q with
  | zero => exact ⟨∅, empty_index m G⟩
  | succ q ih =>
    have he : q.succ + q.succ = q + q + 2 := by omega
    rw [he] at hb ⊢
    push_cast at hb
    have hs : ((q + q : ℕ) : ℝ) ≤ ε * degree m G := by
      push_cast
      linarith
    obtain ⟨S, hS⟩ := ih (by linarith)
    obtain ⟨U, _, hu⟩ := extend_two supply hK hm hn hS hs
    exact ⟨U, hu⟩

end
end DiffMat
