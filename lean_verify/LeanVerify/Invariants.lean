import LeanVerify.Transitions
namespace LeanVerify
def stateroute_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stateroute_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
