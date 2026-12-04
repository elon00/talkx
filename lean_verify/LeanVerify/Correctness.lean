import LeanVerify.Security
namespace LeanVerify
theorem talkx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : talkxMint st amt val = some st') :
    st'.totalSupply <= talkxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold talkxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem talkx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : talkxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold talkxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
