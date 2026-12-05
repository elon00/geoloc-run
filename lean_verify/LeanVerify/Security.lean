import LeanVerify.Invariants
namespace LeanVerify
theorem geoloc_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : geoloc_runMint st amt val = none := by
  simp [geoloc_runMint, hLock]

theorem geoloc_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * geoloc_runUnitCostWei) : geoloc_runMint st amt val = none := by
  unfold geoloc_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem geoloc_run_zero_owner_rejected (st : ContractState) :
    geoloc_runAcceptOwner st 0 = none := by
  simp [geoloc_runAcceptOwner]
end LeanVerify
