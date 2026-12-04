-- Grounded in heart (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def heartUnitCostWei : Nat := 1
def heartMaxCap : Nat := 10000
def heartDecimals : Nat := 9
inductive HeartErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
