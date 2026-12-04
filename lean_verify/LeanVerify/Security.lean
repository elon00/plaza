import LeanVerify.Invariants
namespace LeanVerify
theorem plaza_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plazaMint st amt val = none := by
  simp [plazaMint, hLock]

theorem plaza_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plazaUnitCostWei) : plazaMint st amt val = none := by
  unfold plazaMint
  simp [Nat.not_le_of_lt hUnder]

theorem plaza_zero_owner_rejected (st : ContractState) :
    plazaAcceptOwner st 0 = none := by
  simp [plazaAcceptOwner]
end LeanVerify
