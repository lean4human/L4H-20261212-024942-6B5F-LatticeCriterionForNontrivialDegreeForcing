import Mathlib

open SimpleGraph

universe u

def degreeForcingExactDegree {A : Type*} [AddCommGroup A]
    (S : Finset A) (d : ℕ) : Prop :=
  ∀ a, Nat.card ((addCayley (S : Set A)).neighborSet a) = d

def degreeForcingHasExtension {V : Type u} (F : SimpleGraph V) (d N : ℕ) : Prop :=
  ∃ (W : Type) (_ : Finite W) (G : SimpleGraph W) (_ : G.Connected),
    N ≤ Nat.card W ∧ Nonempty (F ↪g G) ∧
    ∃ (A : Type) (_ : AddCommGroup A) (_ : Finite A) (S : Finset A),
      0 ∉ S ∧ (∀ s ∈ S, -s ∈ S) ∧ degreeForcingExactDegree S d ∧
      Nonempty (G ↪g addCayley (S : Set A))

def degreeForces {V : Type u} (F : SimpleGraph V) [Fintype V]
    [DecidableRel F.Adj] (d : ℕ) : Prop :=
  F.maxDegree ≤ d ∧ ∃ N, ¬ degreeForcingHasExtension F d N

abbrev DegreeForcingArc {V : Type u} (F : SimpleGraph V) :=
  {a : V × V // F.Adj a.1 a.2}

def degreeForcingReverse {V : Type u} {F : SimpleGraph V}
    (a : DegreeForcingArc F) : DegreeForcingArc F :=
  ⟨(a.1.2, a.1.1), a.2.symm⟩

structure DegreeForcingPattern {V : Type u} (F : SimpleGraph V) (d : ℕ) where
  inverse : Fin d → Fin d
  involutive : Function.Involutive inverse
  color : DegreeForcingArc F → Fin d
  reverse_color (a : DegreeForcingArc F) : color (degreeForcingReverse a) = inverse (color a)

abbrev DegreeForcingLattice (d : ℕ) := Fin d → ℤ

noncomputable def degreeForcingSlotBasis (d : ℕ) :
    Module.Basis (Fin d) ℤ (DegreeForcingLattice d) :=
  Pi.basisFun ℤ (Fin d)

noncomputable def degreeForcingRoot {V : Type u} (F : SimpleGraph V) (v : V) : V :=
  (F.connectedComponentMk v).out

noncomputable def degreeForcingRootedWalk {V : Type u} (F : SimpleGraph V) (v : V) :
    F.Walk (degreeForcingRoot F v) v :=
  Classical.choice (ConnectedComponent.exact (F.connectedComponentMk v).out_eq)

noncomputable def degreeForcingWalkSum {V : Type u} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) {v w : V} (walk : F.Walk v w) : DegreeForcingLattice d :=
  match walk with
  | .nil => 0
  | .cons h tail => degreeForcingSlotBasis d (p.color ⟨(_, _), h⟩) + degreeForcingWalkSum p tail

noncomputable def degreeForcingVertexVector {V : Type u} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) (v : V) : DegreeForcingLattice d :=
  degreeForcingWalkSum p (degreeForcingRootedWalk F v)

noncomputable def degreeForcingRelations {V : Type u} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) : Submodule ℤ (DegreeForcingLattice d) :=
  Submodule.span ℤ
    (Set.range (fun i => degreeForcingSlotBasis d i + degreeForcingSlotBasis d (p.inverse i)) ∪
     Set.range (fun a : DegreeForcingArc F =>
       degreeForcingVertexVector p a.1.2 - degreeForcingVertexVector p a.1.1 -
         degreeForcingSlotBasis d (p.color a)))

noncomputable def degreeForcingPassesIn {V : Type u} (F : SimpleGraph V) {d : ℕ}
    (R : Submodule ℤ (DegreeForcingLattice d)) (x : V → DegreeForcingLattice d) : Prop :=
  let slot := fun i : Fin d => R.mkQ (degreeForcingSlotBasis d i)
  let label := fun v : V => R.mkQ (x v)
  (∀ i, slot i ≠ 0) ∧ Function.Injective slot ∧
  (∀ v w, F.Reachable v w → label v = label w → v = w) ∧
  (∀ v w, F.Reachable v w → v ≠ w → ¬ F.Adj v w → ∀ i, label w - label v ≠ slot i)

noncomputable def degreeForcingPasses {V : Type u} {F : SimpleGraph V}
    {d : ℕ} (p : DegreeForcingPattern F d) : Prop :=
  degreeForcingPassesIn F (degreeForcingRelations p) (degreeForcingVertexVector p)

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (F : SimpleGraph V) [Fintype V] [DecidableRel F.Adj],
    (∃ d, F.maxDegree + 2 < d ∧ degreeForces F d) ↔
      ∀ p : DegreeForcingPattern F (F.maxDegree + 3),
        degreeForcingPasses p → Module.finrank ℤ (degreeForcingRelations p) = F.maxDegree + 3
