import LeanVerify.State
namespace LeanVerify
def chinchilla_micro_rollupMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * chinchilla_micro_rollupUnitCostWei then none
  else if st.totalSupply + amount > chinchilla_micro_rollupMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def chinchilla_micro_rollupAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
