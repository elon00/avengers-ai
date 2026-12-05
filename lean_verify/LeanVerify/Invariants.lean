import LeanVerify.Transitions
namespace LeanVerify
def avengers_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= avengers_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
