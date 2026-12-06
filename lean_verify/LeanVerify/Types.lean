-- Grounded in stateroute-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stateroute_gateUnitCostWei : Nat := 100000
def stateroute_gateMaxCap : Nat := 10000
def stateroute_gateDecimals : Nat := 18
inductive StaterouteGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
