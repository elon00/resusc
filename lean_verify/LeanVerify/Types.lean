-- Grounded in resusc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def resuscUnitCostWei : Nat := 1
def resuscMaxCap : Nat := 10000
def resuscDecimals : Nat := 9
inductive ResuscErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
