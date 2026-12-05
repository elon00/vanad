import LeanVerify.Invariants
namespace LeanVerify
theorem vanad_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vanadMint st amt val = none := by
  simp [vanadMint, hLock]

theorem vanad_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vanadUnitCostWei) : vanadMint st amt val = none := by
  unfold vanadMint
  simp [Nat.not_le_of_lt hUnder]

theorem vanad_zero_owner_rejected (st : ContractState) :
    vanadAcceptOwner st 0 = none := by
  simp [vanadAcceptOwner]
end LeanVerify
