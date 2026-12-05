import LeanVerify.Invariants
namespace LeanVerify
theorem avengers_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : avengers_aiMint st amt val = none := by
  simp [avengers_aiMint, hLock]

theorem avengers_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * avengers_aiUnitCostWei) : avengers_aiMint st amt val = none := by
  unfold avengers_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem avengers_ai_zero_owner_rejected (st : ContractState) :
    avengers_aiAcceptOwner st 0 = none := by
  simp [avengers_aiAcceptOwner]
end LeanVerify
