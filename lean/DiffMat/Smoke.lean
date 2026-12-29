module

public import Mathlib.Algebra.Group.Basic

/-! Toolchain check only: right multiplication of a column does not change its quotients. -/

namespace DiffMat

public theorem quotient_mul_right {G : Type*} [Group G] (x y c : G) :
    (x * c) * (y * c)⁻¹ = x * y⁻¹ := by
  simp [mul_assoc]

end DiffMat
