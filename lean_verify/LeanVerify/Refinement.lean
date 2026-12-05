import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_flashloan_vault_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_flashloan_vault_aiMint ethmumbai_flashloan_vault_aiInit 2 (2 * ethmumbai_flashloan_vault_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_flashloan_vault_aiMint { ethmumbai_flashloan_vault_aiInit with locked := 2 } 1 ethmumbai_flashloan_vault_aiUnitCostWei = none := by decide
example : ethmumbai_flashloan_vault_aiAcceptOwner ethmumbai_flashloan_vault_aiInit 0 = none := by decide
end LeanVerify
