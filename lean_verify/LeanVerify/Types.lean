-- Grounded in secgate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def secgate_gateUnitCostWei : Nat := 100000
def secgate_gateMaxCap : Nat := 10000
def secgate_gateDecimals : Nat := 18
inductive SecgateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
