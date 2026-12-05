import LeanVerify.Transitions
namespace LeanVerify
def devgate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= devgate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
