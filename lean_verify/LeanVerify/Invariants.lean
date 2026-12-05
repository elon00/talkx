import LeanVerify.Transitions
namespace LeanVerify
def talkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= talkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
