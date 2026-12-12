import Target

private theorem oneTube (G : SimpleGraph (Fin 1)) :
    (by
      classical
      exact ((Finset.univ : Finset (Finset (Fin 1))).filter fun (block : Finset (Fin 1)) =>
        block.Nonempty ∧ (G.induce (↑block : Set (Fin 1))).Connected) = {Finset.univ}) := by
  classical
  ext block
  simp only [Finset.mem_filter, Finset.mem_univ, true_and,
    Finset.mem_singleton]
  constructor
  · rintro ⟨⟨v, hv⟩, _⟩
    exact Finset.eq_univ_of_forall fun w => (Subsingleton.elim v w) ▸ hv
  · rintro rfl
    refine ⟨⟨0, Finset.mem_univ _⟩, ?_⟩
    rw [SimpleGraph.connected_iff_exists_forall_reachable]
    refine ⟨⟨0, Finset.mem_univ _⟩, fun w => ?_⟩
    rw [Subsingleton.elim w ⟨0, Finset.mem_univ _⟩]

private theorem oneComponent : (by
    classical
    exact ({Finset.univ} : Finset (Finset (Fin 1))).filter (fun block =>
      ∀ larger ∈ ({Finset.univ} : Finset (Finset (Fin 1))), block ⊆ larger → larger = block) =
      {Finset.univ}) := by
  classical
  rw [Finset.filter_singleton, ite_eq_left]
  simp

private theorem oneWeightedPartition : (by
    classical
    let Block := Finset (Fin 1)
    let WeightedBlock := Block × Fin (1 + 1)
    exact (Finset.univ : Finset WeightedBlock).powerset.filter (fun partition =>
      (∀ entry ∈ partition, entry.1 ∈ ({Finset.univ} : Finset Block) ∧ entry.2.val < entry.1.card) ∧
      (∀ left ∈ partition, ∀ right ∈ partition, left ≠ right → Disjoint left.1 right.1) ∧
      (∀ vertex : Fin 1, ∃ entry ∈ partition, vertex ∈ entry.1)) =
      {{((Finset.univ, 0) : WeightedBlock)}}) := by
  classical
  ext partition
  simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ, true_and,
    Finset.mem_singleton]
  constructor
  · rintro ⟨hvalid, _, hcover⟩
    have entry_eq : ∀ entry ∈ partition, entry = (Finset.univ, 0) := by
      intro entry hm
      obtain ⟨hb, hw⟩ := hvalid entry hm
      have hweight : entry.2.val = 0 := by
        simp [hb] at hw
        omega
      exact Prod.ext hb (Fin.ext hweight)
    obtain ⟨entry, hm, _⟩ := hcover 0
    exact Finset.eq_singleton_iff_unique_mem.mpr ⟨entry_eq entry hm ▸ hm, entry_eq⟩
  · rintro rfl
    simp

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  intro h
  have positivity := (h 1 (⊥ : SimpleGraph (Fin 1))).2.2 0 (Nat.zero_le _)
  dsimp only at positivity
  simp only [oneTube (⊥ : SimpleGraph (Fin 1))] at positivity
  simp only [oneComponent, oneWeightedPartition] at positivity
  simp [Finset.filter_singleton] at positivity
