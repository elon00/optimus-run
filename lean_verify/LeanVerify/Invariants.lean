import LeanVerify.Transitions
namespace LeanVerify
def optimus_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimus_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
