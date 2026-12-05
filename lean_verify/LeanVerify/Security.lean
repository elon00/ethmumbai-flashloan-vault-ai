import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_flashloan_vault_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_flashloan_vault_aiMint st amt val = none := by
  simp [ethmumbai_flashloan_vault_aiMint, hLock]

theorem ethmumbai_flashloan_vault_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_flashloan_vault_aiUnitCostWei) : ethmumbai_flashloan_vault_aiMint st amt val = none := by
  unfold ethmumbai_flashloan_vault_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_flashloan_vault_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_flashloan_vault_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_flashloan_vault_aiAcceptOwner]
end LeanVerify
