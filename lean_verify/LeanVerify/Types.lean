-- Grounded in ethmumbai-flashloan-vault-ai (contracts/EMFLASHProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_flashloan_vault_aiUnitCostWei : Nat := 100000
def ethmumbai_flashloan_vault_aiMaxCap : Nat := 10000
def ethmumbai_flashloan_vault_aiDecimals : Nat := 9
inductive EthmumbaiFlashloanVaultAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
