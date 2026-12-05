-- Grounded in tokenz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tokenzUnitCostWei : Nat := 1
def tokenzMaxCap : Nat := 10000
def tokenzDecimals : Nat := 9
inductive TokenzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
