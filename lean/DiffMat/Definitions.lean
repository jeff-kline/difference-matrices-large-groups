module

public import Mathlib

/-!
# Finite difference matrices

Section 2 of *Difference matrices of every index over large finite groups*.
The row set has m movable rows, a pivot and an anchor, so k = m + 2.
Use columns as the first argument of an array. This agrees, in additive
notation, with the transposed axes of PaperLib's Matrix.IsDifferenceMatrix
(google-deepmind/formal-papers, PaperLib/Combinatorics/BlockDesign).
We use the paper's multiplicative conventions throughout.
-/
@[expose] public section

namespace DiffMat
universe u v

abbrev Row (m : ℕ) := Option (Option (Fin m))
abbrev Shift (m : ℕ) (G : Type u) := Fin m → G
abbrev Col (m : ℕ) (G : Type u) := Shift m G × G

variable {m : ℕ} {G : Type u} [Group G] {C : Type v}

/-- Read a column in the representative with anchor equal to one. -/
def readCol (c : Col m G) : Row m → G
  | none => 1
  | some none => c.2
  | some (some i) => c.1 i

/-- Divide on the right by the anchor. -/
def normCol (c : Row m → G) : Col m G :=
  (fun i => c (some (some i)) * (c none)⁻¹, c (some none) * (c none)⁻¹)

def label (c : Row m → G) (i j : Row m) : G := c i * (c j)⁻¹

/-- The finite columns can repeat. Each label has multiplicity t on each
ordered distinct pair. The opposite orientation just inverts the label. -/
def HasIndex (M : C → Row m → G) (t : ℕ) : Prop :=
  Finite C ∧ ∀ i j : Row m, i ≠ j → ∀ g : G,
    Nat.card {c : C // label (M c) i j = g} = t

def Simple (M : C → Row m → G) : Prop :=
  Function.Injective (fun c => normCol (M c))

/-- A set of normalized columns, each used once, without an ordering. -/
def ExistsSimple (m : ℕ) (G : Type u) [Group G] (t : ℕ) : Prop :=
  ∃ S : Set (Col m G), HasIndex (fun c : S => readCol c.val) t

def multiplier (a : Shift m G) : Row m → G
  | none => 1
  | some none => 1
  | some (some i) => a i

/-- Multiply the movable rows on the left. -/
def shifted (a : Shift m G) (c : Row m → G) (i : Row m) : G :=
  multiplier a i * c i

def blocks (M : C → Row m → G) (S : Finset (Shift m G)) :
    (↥S × C) → Row m → G :=
  fun p => shifted p.1.val (M p.2)

end DiffMat
