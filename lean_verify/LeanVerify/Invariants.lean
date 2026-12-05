import LeanVerify.Transitions
namespace LeanVerify
def anvilx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anvilx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
