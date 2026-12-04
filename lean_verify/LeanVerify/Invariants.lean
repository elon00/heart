import LeanVerify.Transitions
namespace LeanVerify
def heartSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heartMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
