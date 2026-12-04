import LeanVerify.Transitions
namespace LeanVerify
def insurexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= insurexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
