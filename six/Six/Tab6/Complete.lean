import Six.Tab6.Step1
import Six.Tab6.Step2
import Six.Tab6.Step3
import Six.Tab6.Step4
import Six.Tab6.Step5
import Six.Tab6.Step6
import Six.Tab6.Step7
import Six.Tab6.Step8
import Six.Tab6.Step9
import Six.Tab6.Step10
import Six.Tab6.Step11
import Six.Tab6.Step12

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
theorem complete {p : ℕ → Prop} (h0 : Tree.every (Safe 6 p) tab0) {m}
    (r : Reachable 6 ⟨6,[],m⟩) : p m := by
  have h1 := step1 h0
  have h2 := step2 h1
  have h3 := step3 h2
  have h4 := step4 h3
  have h5 := step5 h4
  have h6 := step6 h5
  have h7 := step7 h6
  have h8 := step8 h7
  have h9 := step9 h8
  have h10 := step10 h9
  have h11 := step11 h10
  have h12 := step12 h11
  apply Safe.finish (Safe.follow _ r)
  intro k bound
  have options : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
  rcases options with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact root12 h12
  · exact root11 h11
  · exact root10 h10
  · exact root9 h9
  · exact root8 h8
  · exact root7 h7
  · exact root6 h6

end MelissenBridge.Coding.Tab6
