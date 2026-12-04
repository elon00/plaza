-- Grounded in plaza (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def plazaUnitCostWei : Nat := 1
def plazaMaxCap : Nat := 10000
def plazaDecimals : Nat := 9
inductive PlazaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
