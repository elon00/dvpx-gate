import LeanVerify.Correctness
namespace LeanVerify
def dvpx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dvpx_gateMint dvpx_gateInit 2 (2 * dvpx_gateUnitCostWei)).isSome = true := by decide
example : dvpx_gateMint { dvpx_gateInit with locked := 2 } 1 dvpx_gateUnitCostWei = none := by decide
example : dvpx_gateAcceptOwner dvpx_gateInit 0 = none := by decide
end LeanVerify
