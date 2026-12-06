import LeanVerify.Invariants
namespace LeanVerify
theorem chinchilla_micro_rollup_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chinchilla_micro_rollupMint st amt val = none := by
  simp [chinchilla_micro_rollupMint, hLock]

theorem chinchilla_micro_rollup_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chinchilla_micro_rollupUnitCostWei) : chinchilla_micro_rollupMint st amt val = none := by
  unfold chinchilla_micro_rollupMint
  simp [Nat.not_le_of_lt hUnder]

theorem chinchilla_micro_rollup_zero_owner_rejected (st : ContractState) :
    chinchilla_micro_rollupAcceptOwner st 0 = none := by
  simp [chinchilla_micro_rollupAcceptOwner]
end LeanVerify
