import LeanVerify.Invariants
namespace LeanVerify
theorem heart_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heartMint st amt val = none := by
  simp [heartMint, hLock]

theorem heart_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heartUnitCostWei) : heartMint st amt val = none := by
  unfold heartMint
  simp [Nat.not_le_of_lt hUnder]

theorem heart_zero_owner_rejected (st : ContractState) :
    heartAcceptOwner st 0 = none := by
  simp [heartAcceptOwner]
end LeanVerify
