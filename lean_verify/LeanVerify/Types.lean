-- Grounded in avengers-ai (contracts/AvengersDefenseGrid.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def avengers_aiUnitCostWei : Nat := 100000
def avengers_aiMaxCap : Nat := 10000
def avengers_aiDecimals : Nat := 9
inductive AvengersAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
