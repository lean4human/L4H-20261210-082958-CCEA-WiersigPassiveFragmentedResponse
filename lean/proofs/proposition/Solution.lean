-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Eigenstructure.WiersigFragmentedResponse

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro b p m hb hp hm hmax E hβ
  exact D5.S1.Eigenstructure.WiersigFragmentedResponse.sharp_passive_fragmented_response m hb hp hm hmax E hβ
