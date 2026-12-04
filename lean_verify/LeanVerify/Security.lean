import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_web4_arbitrum_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_web4_arbitrumMint st amt val = none := by
  simp [qmoosa_web4_arbitrumMint, hLock]

theorem qmoosa_web4_arbitrum_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_web4_arbitrumUnitCostWei) : qmoosa_web4_arbitrumMint st amt val = none := by
  unfold qmoosa_web4_arbitrumMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_web4_arbitrum_zero_owner_rejected (st : ContractState) :
    qmoosa_web4_arbitrumAcceptOwner st 0 = none := by
  simp [qmoosa_web4_arbitrumAcceptOwner]
end LeanVerify
