-- Grounded in cerc20-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerc20_runUnitCostWei : Nat := 100000
def cerc20_runMaxCap : Nat := 10000
def cerc20_runDecimals : Nat := 18
inductive Cerc20RunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
