import LeanVerify.Transitions
namespace LeanVerify
def secgate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= secgate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
