-- Grounded in anvilx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anvilx_gateUnitCostWei : Nat := 100000
def anvilx_gateMaxCap : Nat := 10000
def anvilx_gateDecimals : Nat := 18
inductive AnvilxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
