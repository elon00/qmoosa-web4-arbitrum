-- Grounded in qmoosa-web4-arbitrum (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_web4_arbitrumUnitCostWei : Nat := 100000
def qmoosa_web4_arbitrumMaxCap : Nat := 10000
def qmoosa_web4_arbitrumDecimals : Nat := 18
inductive QmoosaWeb4ArbitrumErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
