import LeanVerify.Transitions
namespace LeanVerify
def geoloc_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= geoloc_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
