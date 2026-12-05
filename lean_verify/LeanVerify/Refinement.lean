import LeanVerify.Correctness
namespace LeanVerify
def optimus_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimus_runMint optimus_runInit 2 (2 * optimus_runUnitCostWei)).isSome = true := by decide
example : optimus_runMint { optimus_runInit with locked := 2 } 1 optimus_runUnitCostWei = none := by decide
example : optimus_runAcceptOwner optimus_runInit 0 = none := by decide
end LeanVerify
