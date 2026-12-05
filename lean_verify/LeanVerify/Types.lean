-- Grounded in optimus-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optimus_runUnitCostWei : Nat := 100000
def optimus_runMaxCap : Nat := 10000
def optimus_runDecimals : Nat := 18
inductive OptimusRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
