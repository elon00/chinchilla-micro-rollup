import LeanVerify.Security
namespace LeanVerify
theorem chinchilla_micro_rollup_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chinchilla_micro_rollupMint st amt val = some st') :
    st'.totalSupply <= chinchilla_micro_rollupMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chinchilla_micro_rollupMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chinchilla_micro_rollup_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chinchilla_micro_rollupMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chinchilla_micro_rollupMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
