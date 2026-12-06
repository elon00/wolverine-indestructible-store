import LeanVerify.Transitions
namespace LeanVerify
def wolverine_indestructible_storeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wolverine_indestructible_storeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
