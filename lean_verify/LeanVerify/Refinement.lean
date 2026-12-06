import LeanVerify.Correctness
namespace LeanVerify
def secgate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secgate_gateMint secgate_gateInit 2 (2 * secgate_gateUnitCostWei)).isSome = true := by decide
example : secgate_gateMint { secgate_gateInit with locked := 2 } 1 secgate_gateUnitCostWei = none := by decide
example : secgate_gateAcceptOwner secgate_gateInit 0 = none := by decide
end LeanVerify
