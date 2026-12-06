import LeanVerify.Correctness
namespace LeanVerify
def solaris_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solaris_gateMint solaris_gateInit 2 (2 * solaris_gateUnitCostWei)).isSome = true := by decide
example : solaris_gateMint { solaris_gateInit with locked := 2 } 1 solaris_gateUnitCostWei = none := by decide
example : solaris_gateAcceptOwner solaris_gateInit 0 = none := by decide
end LeanVerify
