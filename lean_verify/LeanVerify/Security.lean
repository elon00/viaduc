import LeanVerify.Invariants
namespace LeanVerify
theorem viaduc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : viaducMint st amt val = none := by
  simp [viaducMint, hLock]

theorem viaduc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * viaducUnitCostWei) : viaducMint st amt val = none := by
  unfold viaducMint
  simp [Nat.not_le_of_lt hUnder]

theorem viaduc_zero_owner_rejected (st : ContractState) :
    viaducAcceptOwner st 0 = none := by
  simp [viaducAcceptOwner]
end LeanVerify
