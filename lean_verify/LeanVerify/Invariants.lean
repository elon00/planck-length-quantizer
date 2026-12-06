import LeanVerify.Transitions
namespace LeanVerify
def planck_length_quantizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= planck_length_quantizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
