-- Grounded in solaris-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solaris_gateUnitCostWei : Nat := 100000
def solaris_gateMaxCap : Nat := 10000
def solaris_gateDecimals : Nat := 18
inductive SolarisGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
