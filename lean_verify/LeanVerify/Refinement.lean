import LeanVerify.Correctness
namespace LeanVerify
def anvilx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anvilx_gateMint anvilx_gateInit 2 (2 * anvilx_gateUnitCostWei)).isSome = true := by decide
example : anvilx_gateMint { anvilx_gateInit with locked := 2 } 1 anvilx_gateUnitCostWei = none := by decide
example : anvilx_gateAcceptOwner anvilx_gateInit 0 = none := by decide
end LeanVerify
