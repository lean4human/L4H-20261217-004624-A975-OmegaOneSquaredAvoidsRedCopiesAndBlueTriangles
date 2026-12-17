import Mathlib

def wishpool_target_prop : Prop :=
  let omegaOne : Ordinal.{0} := Ordinal.omega 1
  let alpha := omegaOne * omegaOne
  ∃ red : SimpleGraph alpha.ToType,
    (¬ ∃ e : alpha.ToType ↪o alpha.ToType,
      ∀ a b, a ≠ b → red.Adj (e a) (e b)) ∧
    (¬ ∃ a b c : alpha.ToType,
      a ≠ b ∧ b ≠ c ∧ a ≠ c ∧
      ¬ red.Adj a b ∧ ¬ red.Adj b c ∧ ¬ red.Adj a c)
