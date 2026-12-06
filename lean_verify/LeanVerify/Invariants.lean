import LeanVerify.Transitions
namespace LeanVerify
def phoenix_resurrection_ciSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= phoenix_resurrection_ciMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
