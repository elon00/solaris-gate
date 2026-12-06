import LeanVerify.Transitions
namespace LeanVerify
def solaris_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solaris_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
