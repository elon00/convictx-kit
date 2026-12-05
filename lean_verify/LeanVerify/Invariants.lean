import LeanVerify.Transitions
namespace LeanVerify
def convictx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= convictx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
