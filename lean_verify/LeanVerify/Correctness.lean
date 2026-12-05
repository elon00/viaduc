import LeanVerify.Security
namespace LeanVerify
theorem viaduc_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : viaducMint st amt val = some st') :
    st'.totalSupply <= viaducMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold viaducMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem viaduc_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : viaducMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold viaducMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
