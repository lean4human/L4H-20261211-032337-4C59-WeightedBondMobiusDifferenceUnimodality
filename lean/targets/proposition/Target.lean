import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      let Block := Finset (Fin n)
      let WeightedBlock := Block × Fin (n + 1)
      let WeightedPartition := Finset WeightedBlock
      let tubes : Finset Block :=
        Finset.univ.filter fun block =>
          block.Nonempty ∧ (G.induce (↑block : Set (Fin n))).Connected
      let components := tubes.filter fun block =>
        ∀ larger ∈ tubes, block ⊆ larger → larger = block
      let degreeBound := n - components.card
      let weightedPartitions : Finset WeightedPartition :=
        (Finset.univ : Finset WeightedBlock).powerset.filter fun partition =>
          (∀ entry ∈ partition, entry.1 ∈ tubes ∧ entry.2.val < entry.1.card) ∧
          (∀ left ∈ partition, ∀ right ∈ partition,
            left ≠ right → Disjoint left.1 right.1) ∧
          (∀ vertex : Fin n, ∃ entry ∈ partition, vertex ∈ entry.1)
      let bottom : WeightedPartition :=
        Finset.univ.image fun vertex : Fin n => ({vertex}, (0 : Fin (n + 1)))
      let refines : WeightedPartition → WeightedPartition → Prop :=
        fun lower upper =>
          (∀ small ∈ lower, ∃ large ∈ upper, small.1 ⊆ large.1) ∧
          (∀ large ∈ upper,
            let parts := lower.filter fun small => small.1 ⊆ large.1
            let weight := parts.sum fun entry => entry.2.val
            weight ≤ large.2.val ∧ large.2.val ≤ weight + (parts.card - 1))
      -- Each strict refinement increases rank, which is at most n.
      let mobius : ℕ → WeightedPartition → ℤ := fun depth =>
        Nat.rec (motive := fun _ => WeightedPartition → ℤ) (fun _ => 0)
          (fun _ previous upper =>
            if upper = bottom then 1
            else -(weightedPartitions.sum fun lower =>
              if lower ≠ upper ∧ refines lower upper then previous lower else 0))
          depth
      let maximalPartitions :=
        weightedPartitions.filter fun partition =>
          ∀ entry ∈ partition, entry.1 ∈ components
      let mobiusPolynomial : Polynomial ℤ :=
        maximalPartitions.sum fun partition =>
          Polynomial.C (mobius (n + 1) partition) *
            Polynomial.X ^ (partition.sum fun entry => entry.2.val)
      let properTubes := tubes.filter fun block => block ∉ components
      let tubings := properTubes.powerset.filter fun family =>
        ∀ left ∈ family, ∀ right ∈ family, left ≠ right →
          left ⊆ right ∨ right ⊆ left ∨
            (Disjoint left right ∧ (left ∪ right) ∉ tubes)
      -- A tubing of size j represents a face of codimension j.
      let hPolynomial : Polynomial ℤ :=
        tubings.sum fun family => (Polynomial.X - 1) ^ (degreeBound - family.card)
      let difference := (-1 : Polynomial ℤ) ^ degreeBound * mobiusPolynomial - hPolynomial
      let coefficient := difference.coeff
      (∀ j : ℕ, j ≤ degreeBound → coefficient j = coefficient (degreeBound - j)) ∧
      (∃ peak : ℕ, peak ≤ degreeBound ∧
        (∀ i j : ℕ, i ≤ j → j ≤ peak → coefficient i ≤ coefficient j) ∧
        (∀ i j : ℕ, peak ≤ i → i ≤ j → j ≤ degreeBound → coefficient j ≤ coefficient i)) ∧
      (∀ j : ℕ, j ≤ degreeBound → 0 < coefficient j)
