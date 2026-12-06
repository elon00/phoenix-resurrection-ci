import LeanVerify.State
namespace LeanVerify
def phoenix_resurrection_ciMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * phoenix_resurrection_ciUnitCostWei then none
  else if st.totalSupply + amount > phoenix_resurrection_ciMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def phoenix_resurrection_ciAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
