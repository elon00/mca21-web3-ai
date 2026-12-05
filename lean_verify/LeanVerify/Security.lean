import LeanVerify.Invariants
namespace LeanVerify
theorem mca21_web3_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mca21_web3_aiExecute st n c sig = none := by
  simp [mca21_web3_aiExecute, hP]

theorem mca21_web3_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mca21_web3_aiExecute st n c false = none := by
  simp [mca21_web3_aiExecute]

theorem mca21_web3_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mca21_web3_aiExecute st n c sig = none := by
  unfold mca21_web3_aiExecute
  rw [hSeen]
  simp
end LeanVerify
