import LeanVerify.Invariants
namespace LeanVerify
theorem resusc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : resuscMint st amt val = none := by
  simp [resuscMint, hLock]

theorem resusc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * resuscUnitCostWei) : resuscMint st amt val = none := by
  unfold resuscMint
  simp [Nat.not_le_of_lt hUnder]

theorem resusc_zero_owner_rejected (st : ContractState) :
    resuscAcceptOwner st 0 = none := by
  simp [resuscAcceptOwner]
end LeanVerify
