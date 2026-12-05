import LeanVerify.Invariants
namespace LeanVerify
theorem greenbharat_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : greenbharat_aiExecute st n c sig = none := by
  simp [greenbharat_aiExecute, hP]

theorem greenbharat_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    greenbharat_aiExecute st n c false = none := by
  simp [greenbharat_aiExecute]

theorem greenbharat_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : greenbharat_aiExecute st n c sig = none := by
  unfold greenbharat_aiExecute
  rw [hSeen]
  simp
end LeanVerify
