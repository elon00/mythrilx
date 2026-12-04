import LeanVerify.Transitions
namespace LeanVerify
def mythrilxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mythrilxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
