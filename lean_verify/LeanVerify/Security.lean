import LeanVerify.Invariants
namespace LeanVerify
theorem del_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : del_aiExecute st n c sig = none := by
  simp [del_aiExecute, hP]

theorem del_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    del_aiExecute st n c false = none := by
  simp [del_aiExecute]

theorem del_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : del_aiExecute st n c sig = none := by
  unfold del_aiExecute
  rw [hSeen]
  simp
end LeanVerify
