import Mathlib

open Ordinal

universe u

def wishpool_target_prop : Prop :=
  ∀ γ : Ordinal.{u}, γ.card ≤ Cardinal.aleph0 →
    let β : Ordinal.{u} := Ordinal.omega0.{u} ^ γ
    3 ≤ β →
      let α : Ordinal.{u} := Ordinal.omega0.{u} ^ β
      ∀ red blue : SimpleGraph α.ToType, IsCompl red blue →
        (∃ s : Set α.ToType, red.IsClique s ∧ typeLT ↥s = α) ∨
          (∃ s : Set α.ToType, blue.IsClique s ∧ Cardinal.mk ↥s = 3)
