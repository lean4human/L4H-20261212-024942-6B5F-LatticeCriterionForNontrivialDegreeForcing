-- trureturing-ref: a227424c6c10539c2a6825b32f70aba37ff6f2c2
import Target
import D5.S3.Combinatorics.Graph.CayleyGraphs.FokamSouopBitjokaDegreeForcing

open SimpleGraph
open D5.S3.Combinatorics.Graph.CayleyGraphs

private def toUpstreamPattern {V : Type*} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) : FokamSouopBitjokaDegreeForcing.Pattern F d :=
  ⟨p.inverse, p.involutive, p.color, p.reverse_color⟩

private theorem walkSum_eq {V : Type*} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) {v w : V} (walk : F.Walk v w) :
    degreeForcingWalkSum p walk = (toUpstreamPattern p).walkSum walk := by
  induction walk with
  | nil => rfl
  | cons h tail ih =>
    rw [degreeForcingWalkSum, FokamSouopBitjokaDegreeForcing.Pattern.walkSum]
    let step := degreeForcingSlotBasis d (p.color ⟨(_, _), h⟩)
    change step + degreeForcingWalkSum p tail =
      step + (toUpstreamPattern p).walkSum tail
    exact congrArg (fun sum => step + sum) ih

private theorem relations_eq {V : Type*} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) :
    degreeForcingRelations p = (toUpstreamPattern p).relations := by
  let inverseRelation := fun i =>
    degreeForcingSlotBasis d i + degreeForcingSlotBasis d (p.inverse i)
  change
    Submodule.span ℤ (Set.range inverseRelation ∪ Set.range (fun a : DegreeForcingArc F =>
      degreeForcingWalkSum p (degreeForcingRootedWalk F a.1.2) -
      degreeForcingWalkSum p (degreeForcingRootedWalk F a.1.1) -
        degreeForcingSlotBasis d (p.color a))) =
    Submodule.span ℤ (Set.range inverseRelation ∪ Set.range (fun a : DegreeForcingArc F =>
      (toUpstreamPattern p).walkSum (degreeForcingRootedWalk F a.1.2) -
      (toUpstreamPattern p).walkSum (degreeForcingRootedWalk F a.1.1) -
        degreeForcingSlotBasis d (p.color a)))
  simp only [walkSum_eq]

private theorem passes_iff {V : Type*} {F : SimpleGraph V} {d : ℕ}
    (p : DegreeForcingPattern F d) :
    degreeForcingPasses p ↔ (toUpstreamPattern p).Passes := by
  change degreeForcingPassesIn F (degreeForcingRelations p)
    (fun v => degreeForcingWalkSum p (degreeForcingRootedWalk F v)) ↔
      (toUpstreamPattern p).Passes
  rw [relations_eq p]
  simp only [walkSum_eq]
  constructor
  · rintro ⟨hz, hs, hv, hn⟩
    exact ⟨hz, hs, fun h he => hv _ _ h he, fun h hne ha i => hn _ _ h hne ha i⟩
  · intro h
    exact ⟨h.slot_ne_zero, h.slot_injective, fun _ _ hr he => h.label_injective hr he,
      fun _ _ hr hne ha i => h.nonedge hr hne ha i⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro V F _ _
  constructor
  · intro h p hp
    rw [relations_eq p]
    exact (FokamSouopBitjokaDegreeForcing.result (F := F)).mp h
      (toUpstreamPattern p) ((passes_iff p).mp hp)
  · intro h
    apply (FokamSouopBitjokaDegreeForcing.result (F := F)).mpr
    rintro ⟨inverse, hi, color, hc⟩ hp
    let p : DegreeForcingPattern F (F.maxDegree + 3) := ⟨inverse, hi, color, hc⟩
    change (toUpstreamPattern p).Passes at hp
    change Module.finrank ℤ (toUpstreamPattern p).relations = _
    rw [← relations_eq p]
    exact h p ((passes_iff p).mpr hp)
