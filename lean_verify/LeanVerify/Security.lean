import LeanVerify.Invariants
namespace LeanVerify
theorem phoenix_resurrection_ci_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : phoenix_resurrection_ciMint st amt val = none := by
  simp [phoenix_resurrection_ciMint, hLock]

theorem phoenix_resurrection_ci_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * phoenix_resurrection_ciUnitCostWei) : phoenix_resurrection_ciMint st amt val = none := by
  unfold phoenix_resurrection_ciMint
  simp [Nat.not_le_of_lt hUnder]

theorem phoenix_resurrection_ci_zero_owner_rejected (st : ContractState) :
    phoenix_resurrection_ciAcceptOwner st 0 = none := by
  simp [phoenix_resurrection_ciAcceptOwner]
end LeanVerify
