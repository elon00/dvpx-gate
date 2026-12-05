-- Grounded in dvpx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dvpx_gateUnitCostWei : Nat := 100000
def dvpx_gateMaxCap : Nat := 10000
def dvpx_gateDecimals : Nat := 18
inductive DvpxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
