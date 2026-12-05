-- Grounded in convictx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def convictx_kitUnitCostWei : Nat := 100000
def convictx_kitMaxCap : Nat := 10000
def convictx_kitDecimals : Nat := 18
inductive ConvictxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
