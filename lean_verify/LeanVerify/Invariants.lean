import LeanVerify.Transitions
namespace LeanVerify
def flashmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
