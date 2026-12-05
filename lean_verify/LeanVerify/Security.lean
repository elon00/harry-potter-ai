import LeanVerify.Invariants
namespace LeanVerify
theorem harry_potter_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : harry_potter_aiMint st amt val = none := by
  simp [harry_potter_aiMint, hLock]

theorem harry_potter_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * harry_potter_aiUnitCostWei) : harry_potter_aiMint st amt val = none := by
  unfold harry_potter_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem harry_potter_ai_zero_owner_rejected (st : ContractState) :
    harry_potter_aiAcceptOwner st 0 = none := by
  simp [harry_potter_aiAcceptOwner]
end LeanVerify
