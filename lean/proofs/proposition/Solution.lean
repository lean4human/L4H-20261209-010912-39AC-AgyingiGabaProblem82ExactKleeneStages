-- trureturing-ref: 780a0667dd08f5c8c192a3aac162200c3af08b9a
import Target
import D5.S3.Topology.QuasiMetric.AgyingiGaba82

open D5.S3.Topology.QuasiMetric.AgyingiGaba82

theorem wishpool_solution : wishpool_target_prop := by
  intro α _
  have h := problem8_2 α
  obtain ⟨hbound, hrefl, htri, hT0, hhyp, hnonexp, _, _, _, hfixed, _⟩ := h
  refine ⟨Cube (Index α), inferInstance, d, step α, ?_, ⟨1, ?_⟩,
    ?_, hrefl, htri, hT0, ?_, hnonexp, ?_, ?_⟩
  · intro x y
    exact (hbound x y).1
  · intro x y
    exact (hbound x y).2.1
  · intro x y
    exact (hbound x y).2.2
  · intro S hr hc
    obtain ⟨z, hz⟩ := hhyp S (fun p => p.val.1)
      (fun p => p.val.2.1) (fun p => p.val.2.2)
      (fun p => (hr p.val p.property).1)
      (fun p => (hr p.val p.property).2)
      (fun p q => hc p.val p.property q.val q.property)
    exact ⟨z, fun p hp => hz ⟨p, hp⟩⟩
  · exact (hfixed α).2 le_rfl
  · intro β hβ h'
    exact (not_le_of_gt hβ) ((hfixed β).1 h')
