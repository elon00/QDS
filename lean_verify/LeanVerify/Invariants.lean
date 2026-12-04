import LeanVerify.Transitions
namespace LeanVerify
def qdsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qdsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
