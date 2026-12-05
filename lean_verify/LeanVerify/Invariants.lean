import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_flashloan_vault_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_flashloan_vault_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
