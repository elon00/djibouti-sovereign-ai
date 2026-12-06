import LeanVerify.Invariants
namespace LeanVerify
theorem djibouti_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : djibouti_sovereign_aiExecute st n c sig = none := by
  simp [djibouti_sovereign_aiExecute, hP]

theorem djibouti_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    djibouti_sovereign_aiExecute st n c false = none := by
  simp [djibouti_sovereign_aiExecute]

theorem djibouti_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : djibouti_sovereign_aiExecute st n c sig = none := by
  unfold djibouti_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
