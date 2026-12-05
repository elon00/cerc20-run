import LeanVerify.Correctness
namespace LeanVerify
def cerc20_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerc20_runMint cerc20_runInit 2 (2 * cerc20_runUnitCostWei)).isSome = true := by decide
example : cerc20_runMint { cerc20_runInit with locked := 2 } 1 cerc20_runUnitCostWei = none := by decide
example : cerc20_runAcceptOwner cerc20_runInit 0 = none := by decide
end LeanVerify
