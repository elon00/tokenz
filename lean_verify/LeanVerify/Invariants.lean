import LeanVerify.Transitions
namespace LeanVerify
def tokenzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tokenzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
