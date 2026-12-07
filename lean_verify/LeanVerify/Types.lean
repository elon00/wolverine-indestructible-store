-- Grounded in wolverine-indestructible-store (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wolverine_indestructible_storeUnitCostWei : Nat := 100000
def wolverine_indestructible_storeMaxCap : Nat := 10000
def wolverine_indestructible_storeDecimals : Nat := 18
inductive WolverineIndestructibleStoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
