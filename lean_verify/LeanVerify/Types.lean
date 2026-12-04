-- Grounded in insurex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def insurexUnitCostWei : Nat := 100000
def insurexMaxCap : Nat := 10000
def insurexDecimals : Nat := 18
inductive InsurexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
