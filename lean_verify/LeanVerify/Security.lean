import LeanVerify.Invariants
namespace LeanVerify
theorem insurex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : insurexMint st amt val = none := by
  simp [insurexMint, hLock]

theorem insurex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * insurexUnitCostWei) : insurexMint st amt val = none := by
  unfold insurexMint
  simp [Nat.not_le_of_lt hUnder]

theorem insurex_zero_owner_rejected (st : ContractState) :
    insurexAcceptOwner st 0 = none := by
  simp [insurexAcceptOwner]
end LeanVerify
