import LeanVerify.Invariants
namespace LeanVerify
theorem blockx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blockxMint st amt val = none := by
  simp [blockxMint, hLock]

theorem blockx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blockxUnitCostWei) : blockxMint st amt val = none := by
  unfold blockxMint
  simp [Nat.not_le_of_lt hUnder]

theorem blockx_zero_owner_rejected (st : ContractState) :
    blockxAcceptOwner st 0 = none := by
  simp [blockxAcceptOwner]
end LeanVerify
