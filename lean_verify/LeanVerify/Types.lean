-- Grounded in somnia-grid-trading-ai (contracts/SOMGRIDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_grid_trading_aiUnitCostWei : Nat := 100000
def somnia_grid_trading_aiMaxCap : Nat := 10000
def somnia_grid_trading_aiDecimals : Nat := 9
inductive SomniaGridTradingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
