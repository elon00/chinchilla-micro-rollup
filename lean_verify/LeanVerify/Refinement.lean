import LeanVerify.Correctness
namespace LeanVerify
def chinchilla_micro_rollupInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chinchilla_micro_rollupMint chinchilla_micro_rollupInit 2 (2 * chinchilla_micro_rollupUnitCostWei)).isSome = true := by decide
example : chinchilla_micro_rollupMint { chinchilla_micro_rollupInit with locked := 2 } 1 chinchilla_micro_rollupUnitCostWei = none := by decide
example : chinchilla_micro_rollupAcceptOwner chinchilla_micro_rollupInit 0 = none := by decide
end LeanVerify
