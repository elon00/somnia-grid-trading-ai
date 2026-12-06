import LeanVerify.Transitions
namespace LeanVerify
def somnia_grid_trading_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_grid_trading_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
