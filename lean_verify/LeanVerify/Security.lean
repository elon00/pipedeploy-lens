import LeanVerify.Invariants
namespace LeanVerify
theorem pipedeploy_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipedeploy_lensMint st amt val = none := by
  simp [pipedeploy_lensMint, hLock]

theorem pipedeploy_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipedeploy_lensUnitCostWei) : pipedeploy_lensMint st amt val = none := by
  unfold pipedeploy_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipedeploy_lens_zero_owner_rejected (st : ContractState) :
    pipedeploy_lensAcceptOwner st 0 = none := by
  simp [pipedeploy_lensAcceptOwner]
end LeanVerify
