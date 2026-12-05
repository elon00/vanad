-- Grounded in vanad (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vanadUnitCostWei : Nat := 1
def vanadMaxCap : Nat := 10000
def vanadDecimals : Nat := 9
inductive VanadErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
