import LeanVerify.Invariants
namespace LeanVerify
theorem tonga_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : tonga_sovereign_aiExecute st n c sig = none := by
  simp [tonga_sovereign_aiExecute, hP]

theorem tonga_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    tonga_sovereign_aiExecute st n c false = none := by
  simp [tonga_sovereign_aiExecute]

theorem tonga_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : tonga_sovereign_aiExecute st n c sig = none := by
  unfold tonga_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
