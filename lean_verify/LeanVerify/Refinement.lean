import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_web4_arbitrumInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_web4_arbitrumMint qmoosa_web4_arbitrumInit 2 (2 * qmoosa_web4_arbitrumUnitCostWei)).isSome = true := by decide
example : qmoosa_web4_arbitrumMint { qmoosa_web4_arbitrumInit with locked := 2 } 1 qmoosa_web4_arbitrumUnitCostWei = none := by decide
example : qmoosa_web4_arbitrumAcceptOwner qmoosa_web4_arbitrumInit 0 = none := by decide
end LeanVerify
