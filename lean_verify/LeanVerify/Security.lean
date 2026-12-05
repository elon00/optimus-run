import LeanVerify.Invariants
namespace LeanVerify
theorem optimus_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimus_runMint st amt val = none := by
  simp [optimus_runMint, hLock]

theorem optimus_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimus_runUnitCostWei) : optimus_runMint st amt val = none := by
  unfold optimus_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimus_run_zero_owner_rejected (st : ContractState) :
    optimus_runAcceptOwner st 0 = none := by
  simp [optimus_runAcceptOwner]
end LeanVerify
