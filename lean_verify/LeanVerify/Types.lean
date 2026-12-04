-- Grounded in QDS (contracts/QDSBondingCurveToken.sol, contracts/QDSConwayRegistry.sol, contracts/QDSEventMarketRouter.sol, contracts/QDSQuantumVault.sol)
namespace LeanVerify
def qdsUnitCostWei : Nat := 1
def qdsMaxCap : Nat := 10000
def qdsDecimals : Nat := 18
inductive QdsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
