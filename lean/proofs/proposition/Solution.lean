-- trureturing-ref: 0df1cb3a6635a0965c8f659a18e9ed68d84e67a8
import Target
import D5.S3.Arith.ModularForms.DesignatedSummandCongruence

private theorem yaqubiMirzavaziri61_count_eq (k m : ℕ) :
    YaqubiMirzavaziri61.A k m =
      D5.S3.Combinatorics.Partitions.DesignatedSummands.markedCount k m := by
  change Nat.card (D5.S3.Combinatorics.Partitions.DesignatedSummands.MarkedTuple k m) = _
  exact Nat.card_eq_fintype_card

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk e
  simpa only [yaqubiMirzavaziri61_count_eq] using
    D5.S3.Arith.ModularForms.DesignatedSummandCongruence.result k e hk
