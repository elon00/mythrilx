-- Grounded in mythrilx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mythrilxUnitCostWei : Nat := 100000
def mythrilxMaxCap : Nat := 10000
def mythrilxDecimals : Nat := 18
inductive MythrilxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
