import LeanVerify.Invariants
namespace LeanVerify
theorem flashm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashmMint st amt val = none := by
  simp [flashmMint, hLock]

theorem flashm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashmUnitCostWei) : flashmMint st amt val = none := by
  unfold flashmMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashm_zero_owner_rejected (st : ContractState) :
    flashmAcceptOwner st 0 = none := by
  simp [flashmAcceptOwner]
end LeanVerify
