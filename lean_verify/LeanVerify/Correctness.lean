import LeanVerify.Security
namespace LeanVerify
theorem phoenix_resurrection_ci_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : phoenix_resurrection_ciMint st amt val = some st') :
    st'.totalSupply <= phoenix_resurrection_ciMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold phoenix_resurrection_ciMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem phoenix_resurrection_ci_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : phoenix_resurrection_ciMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold phoenix_resurrection_ciMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
