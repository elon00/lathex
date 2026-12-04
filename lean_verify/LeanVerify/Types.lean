-- Grounded in lathex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lathexUnitCostWei : Nat := 1
def lathexMaxCap : Nat := 10000
def lathexDecimals : Nat := 9
inductive LathexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
