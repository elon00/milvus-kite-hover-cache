import LeanVerify.Transitions
namespace LeanVerify
def milvus_kite_hover_cacheSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= milvus_kite_hover_cacheMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
