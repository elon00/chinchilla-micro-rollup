-- Grounded in chinchilla-micro-rollup (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chinchilla_micro_rollupUnitCostWei : Nat := 100000
def chinchilla_micro_rollupMaxCap : Nat := 10000
def chinchilla_micro_rollupDecimals : Nat := 18
inductive ChinchillaMicroRollupErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
