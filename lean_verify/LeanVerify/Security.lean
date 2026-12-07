import LeanVerify.Invariants
namespace LeanVerify
theorem malta_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : malta_sovereign_aiExecute st n c sig = none := by
  simp [malta_sovereign_aiExecute, hP]

theorem malta_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    malta_sovereign_aiExecute st n c false = none := by
  simp [malta_sovereign_aiExecute]

theorem malta_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : malta_sovereign_aiExecute st n c sig = none := by
  unfold malta_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
