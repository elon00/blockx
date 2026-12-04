import LeanVerify.Transitions
namespace LeanVerify
def blockxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blockxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
