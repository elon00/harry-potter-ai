import LeanVerify.Transitions
namespace LeanVerify
def harry_potter_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= harry_potter_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
