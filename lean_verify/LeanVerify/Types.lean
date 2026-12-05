-- Grounded in viaduc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def viaducUnitCostWei : Nat := 1
def viaducMaxCap : Nat := 10000
def viaducDecimals : Nat := 9
inductive ViaducErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
