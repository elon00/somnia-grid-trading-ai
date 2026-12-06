import LeanVerify.Security
namespace LeanVerify
theorem somnia_grid_trading_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : somnia_grid_trading_aiMint st amt val = some st') :
    st'.totalSupply <= somnia_grid_trading_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold somnia_grid_trading_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem somnia_grid_trading_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : somnia_grid_trading_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold somnia_grid_trading_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
