import LeanVerify.Invariants
namespace LeanVerify
theorem tokenz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tokenzMint st amt val = none := by
  simp [tokenzMint, hLock]

theorem tokenz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tokenzUnitCostWei) : tokenzMint st amt val = none := by
  unfold tokenzMint
  simp [Nat.not_le_of_lt hUnder]

theorem tokenz_zero_owner_rejected (st : ContractState) :
    tokenzAcceptOwner st 0 = none := by
  simp [tokenzAcceptOwner]
end LeanVerify
