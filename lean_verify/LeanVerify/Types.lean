-- Grounded in devgate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def devgate_kitUnitCostWei : Nat := 100000
def devgate_kitMaxCap : Nat := 10000
def devgate_kitDecimals : Nat := 18
inductive DevgateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
