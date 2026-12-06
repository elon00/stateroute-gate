import LeanVerify.Correctness
namespace LeanVerify
def stateroute_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stateroute_gateMint stateroute_gateInit 2 (2 * stateroute_gateUnitCostWei)).isSome = true := by decide
example : stateroute_gateMint { stateroute_gateInit with locked := 2 } 1 stateroute_gateUnitCostWei = none := by decide
example : stateroute_gateAcceptOwner stateroute_gateInit 0 = none := by decide
end LeanVerify
