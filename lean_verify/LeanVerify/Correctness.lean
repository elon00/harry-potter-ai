import LeanVerify.Security
namespace LeanVerify
theorem harry_potter_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : harry_potter_aiMint st amt val = some st') :
    st'.totalSupply <= harry_potter_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold harry_potter_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem harry_potter_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : harry_potter_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold harry_potter_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
