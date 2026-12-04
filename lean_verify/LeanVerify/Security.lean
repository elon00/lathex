import LeanVerify.Invariants
namespace LeanVerify
theorem lathex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lathexMint st amt val = none := by
  simp [lathexMint, hLock]

theorem lathex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lathexUnitCostWei) : lathexMint st amt val = none := by
  unfold lathexMint
  simp [Nat.not_le_of_lt hUnder]

theorem lathex_zero_owner_rejected (st : ContractState) :
    lathexAcceptOwner st 0 = none := by
  simp [lathexAcceptOwner]
end LeanVerify
