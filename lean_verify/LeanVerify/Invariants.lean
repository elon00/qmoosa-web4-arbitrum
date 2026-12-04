import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_web4_arbitrumSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_web4_arbitrumMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
