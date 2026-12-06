import LeanVerify.Correctness
namespace LeanVerify
def pipedeploy_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipedeploy_lensMint pipedeploy_lensInit 2 (2 * pipedeploy_lensUnitCostWei)).isSome = true := by decide
example : pipedeploy_lensMint { pipedeploy_lensInit with locked := 2 } 1 pipedeploy_lensUnitCostWei = none := by decide
example : pipedeploy_lensAcceptOwner pipedeploy_lensInit 0 = none := by decide
end LeanVerify
