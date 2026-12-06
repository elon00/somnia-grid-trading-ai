import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_grid_trading_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_grid_trading_aiMint st amt val = none := by
  simp [somnia_grid_trading_aiMint, hLock]

theorem somnia_grid_trading_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_grid_trading_aiUnitCostWei) : somnia_grid_trading_aiMint st amt val = none := by
  unfold somnia_grid_trading_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_grid_trading_ai_zero_owner_rejected (st : ContractState) :
    somnia_grid_trading_aiAcceptOwner st 0 = none := by
  simp [somnia_grid_trading_aiAcceptOwner]
end LeanVerify
