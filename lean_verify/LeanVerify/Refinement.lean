import LeanVerify.Correctness
namespace LeanVerify
def somnia_grid_trading_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_grid_trading_aiMint somnia_grid_trading_aiInit 2 (2 * somnia_grid_trading_aiUnitCostWei)).isSome = true := by decide
example : somnia_grid_trading_aiMint { somnia_grid_trading_aiInit with locked := 2 } 1 somnia_grid_trading_aiUnitCostWei = none := by decide
example : somnia_grid_trading_aiAcceptOwner somnia_grid_trading_aiInit 0 = none := by decide
end LeanVerify
