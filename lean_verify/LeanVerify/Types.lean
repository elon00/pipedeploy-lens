-- Grounded in pipedeploy-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipedeploy_lensUnitCostWei : Nat := 100000
def pipedeploy_lensMaxCap : Nat := 10000
def pipedeploy_lensDecimals : Nat := 18
inductive PipedeployLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
