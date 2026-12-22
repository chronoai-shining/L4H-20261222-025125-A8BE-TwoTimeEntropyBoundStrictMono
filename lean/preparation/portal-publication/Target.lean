import Mathlib

noncomputable def lgiTwoTimeEntropyBound (α : ℝ) : ℝ :=
  -Real.log ((1+α+Real.sqrt (1-2*α))/4)/Real.log 2

def wishpool_target_prop : Prop :=
  StrictMonoOn lgiTwoTimeEntropyBound (Set.Icc (0:ℝ) (1/2)) ∧
  ContinuousOn lgiTwoTimeEntropyBound (Set.Icc (0:ℝ) (1/2)) ∧
  lgiTwoTimeEntropyBound 0 = 1 ∧
  lgiTwoTimeEntropyBound (1/2) = Real.log (8/3)/Real.log 2
