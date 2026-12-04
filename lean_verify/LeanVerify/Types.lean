-- Grounded in blockx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blockxUnitCostWei : Nat := 1
def blockxMaxCap : Nat := 10000
def blockxDecimals : Nat := 9
inductive BlockxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
