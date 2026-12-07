import LeanVerify.Transitions
namespace LeanVerify
def chinchilla_micro_rollupSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chinchilla_micro_rollupMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
