import LeanVerify.Transitions
namespace LeanVerify
def vanadSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vanadMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
