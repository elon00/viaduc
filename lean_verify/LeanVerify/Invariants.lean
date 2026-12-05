import LeanVerify.Transitions
namespace LeanVerify
def viaducSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= viaducMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
