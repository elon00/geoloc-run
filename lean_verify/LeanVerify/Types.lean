-- Grounded in geoloc-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def geoloc_runUnitCostWei : Nat := 100000
def geoloc_runMaxCap : Nat := 10000
def geoloc_runDecimals : Nat := 18
inductive GeolocRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
