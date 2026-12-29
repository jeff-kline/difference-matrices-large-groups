module

public import DiffMat.Definitions

/-! The quotient convention, normalization, and transport of multiplicities. -/
@[expose] public section

namespace DiffMat
universe u v w
variable {m : ℕ} {G : Type u} [Group G] {C : Type v} {M : C → Row m → G}

theorem label_reverse (c : Row m → G) (i j : Row m) :
    label c j i = (label c i j)⁻¹ := by
  simp only [label, mul_inv_rev, inv_inv]

theorem read_norm (c : Row m → G) (i : Row m) :
    readCol (normCol c) i = c i * (c none)⁻¹ := by
  rcases i with _ | (_ | i)
  · simp [readCol]
  · rfl
  · rfl

theorem norm_read (c : Col m G) : normCol (readCol c) = c := by
  simp [normCol, readCol]

theorem label_normalize (c : Row m → G) (i j : Row m) :
    label (readCol (normCol c)) i j = label c i j := by
  simp only [label, read_norm]
  group

theorem normCol_eq_iff (c d : Row m → G) :
    normCol c = normCol d ↔ ∃ r : G, ∀ i, c i = d i * r := by
  constructor
  · intro h
    refine ⟨(d none)⁻¹ * c none, fun i => ?_⟩
    have hi := congrArg (fun z : Col m G => readCol z i) h
    change readCol (normCol c) i = readCol (normCol d) i at hi
    rw [read_norm, read_norm] at hi
    calc
      c i = c i * (c none)⁻¹ * c none := by group
      _ = d i * (d none)⁻¹ * c none := by rw [hi]
      _ = _ := mul_assoc _ _ _
  · rintro ⟨r, hr⟩
    have h (i : Row m) : c i * (c none)⁻¹ = d i * (d none)⁻¹ := by
      rw [hr i, hr none]
      group
    exact Prod.ext (funext fun i => h (some (some i))) (h (some none))

theorem one_label_bijective (hM : HasIndex M 1) (i j : Row m) (hij : i ≠ j) :
    Function.Bijective (fun c => label (M c) i j) := by
  classical
  letI : Finite C := hM.1
  letI := Fintype.ofFinite C
  have hu (g : G) : ∃ c : C, label (M c) i j = g ∧
      ∀ d : C, label (M d) i j = g → d = c := by
    have h := hM.2 i j hij g
    rw [Nat.card_eq_fintype_card] at h
    obtain ⟨c, hc⟩ := Fintype.card_eq_one_iff.mp h
    exact ⟨c.val, c.property, fun d hd => congrArg Subtype.val (hc ⟨d, hd⟩)⟩
  constructor
  · intro c d h
    obtain ⟨x, _, hx⟩ := hu (label (M d) i j)
    exact (hx c h).trans (hx d rfl).symm
  · intro g
    obtain ⟨x, hx, _⟩ := hu g
    exact ⟨x, hx⟩

/-- Reindex by a bijection and normalize each column. -/
theorem index_transport {D : Type w} {N : D → Row m → G} {t : ℕ}
    (hM : HasIndex M t) (e : C ≃ D) (he : ∀ c, N (e c) = readCol (normCol (M c))) :
    HasIndex N t := by
  letI : Finite C := hM.1
  refine ⟨Finite.of_surjective e e.surjective, ?_⟩
  intro i j hij g
  have h (c : C) : label (M c) i j = g ↔ label (N (e c)) i j = g := by
    rw [he, label_normalize]
  let f : {c : C // label (M c) i j = g} ≃ {d : D // label (N d) i j = g} :=
    { toFun := fun x => ⟨e x.val, (h x.val).mp x.property⟩
      invFun := fun y => ⟨e.symm y.val, (h (e.symm y.val)).mpr (by
        rw [e.apply_symm_apply]
        exact y.property)⟩
      left_inv := fun x => Subtype.ext (e.symm_apply_apply x.val)
      right_inv := fun y => Subtype.ext (e.apply_symm_apply y.val) }
  exact (Nat.card_congr f).symm.trans (hM.2 i j hij g)

/-- The range is a set of representatives with no multiplicity lost. -/
theorem simple_to_set {t : ℕ} (hM : HasIndex M t) (hs : Simple M) :
    ExistsSimple m G t := by
  let f := fun c => normCol (M c)
  let e : C ≃ Set.range f := Equiv.ofInjective f hs
  refine ⟨Set.range f, index_transport hM e ?_⟩
  intro c
  rfl

end DiffMat
