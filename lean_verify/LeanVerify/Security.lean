import LeanVerify.Invariants
namespace LeanVerify
theorem saudi_arabia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : saudi_arabia_sovereign_aiExecute st n c sig = none := by
  simp [saudi_arabia_sovereign_aiExecute, hP]

theorem saudi_arabia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    saudi_arabia_sovereign_aiExecute st n c false = none := by
  simp [saudi_arabia_sovereign_aiExecute]

theorem saudi_arabia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : saudi_arabia_sovereign_aiExecute st n c sig = none := by
  unfold saudi_arabia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
