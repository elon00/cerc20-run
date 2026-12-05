import LeanVerify.Invariants
namespace LeanVerify
theorem cerc20_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerc20_runMint st amt val = none := by
  simp [cerc20_runMint, hLock]

theorem cerc20_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerc20_runUnitCostWei) : cerc20_runMint st amt val = none := by
  unfold cerc20_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerc20_run_zero_owner_rejected (st : ContractState) :
    cerc20_runAcceptOwner st 0 = none := by
  simp [cerc20_runAcceptOwner]
end LeanVerify
