import LeanVerify.Invariants
namespace LeanVerify
theorem mythrilx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mythrilxMint st amt val = none := by
  simp [mythrilxMint, hLock]

theorem mythrilx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mythrilxUnitCostWei) : mythrilxMint st amt val = none := by
  unfold mythrilxMint
  simp [Nat.not_le_of_lt hUnder]

theorem mythrilx_zero_owner_rejected (st : ContractState) :
    mythrilxAcceptOwner st 0 = none := by
  simp [mythrilxAcceptOwner]
end LeanVerify
