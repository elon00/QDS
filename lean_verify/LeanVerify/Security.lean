import LeanVerify.Invariants
namespace LeanVerify
theorem qds_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qdsMint st amt val = none := by
  simp [qdsMint, hLock]

theorem qds_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qdsUnitCostWei) : qdsMint st amt val = none := by
  unfold qdsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qds_zero_owner_rejected (st : ContractState) :
    qdsAcceptOwner st 0 = none := by
  simp [qdsAcceptOwner]
end LeanVerify
