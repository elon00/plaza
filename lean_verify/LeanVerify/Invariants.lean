import LeanVerify.Transitions
namespace LeanVerify
def plazaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plazaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
