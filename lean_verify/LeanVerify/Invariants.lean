import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_agentpaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_agentpayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
