import LeanVerify.Transitions
namespace LeanVerify
def lathexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lathexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
