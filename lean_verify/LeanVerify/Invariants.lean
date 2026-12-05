import LeanVerify.Transitions
namespace LeanVerify
def cerc20_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerc20_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
