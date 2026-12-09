-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.FullSpark.MinimumRank

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ G _
  exact (D5.FullSpark.minimum_rank_eq G ℝ).2
