import LeanVerify.Transitions
namespace LeanVerify
def resuscSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= resuscMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
