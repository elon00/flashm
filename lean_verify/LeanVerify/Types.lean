-- Grounded in flashm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashmUnitCostWei : Nat := 1
def flashmMaxCap : Nat := 10000
def flashmDecimals : Nat := 9
inductive FlashmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
