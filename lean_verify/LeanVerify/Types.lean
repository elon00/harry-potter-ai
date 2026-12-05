-- Grounded in harry-potter-ai (contracts/PotterSpellEscrow.sol, src/main.rs, src/potter_spell_service.py, tests/reality_check_harness.py)
namespace LeanVerify
def harry_potter_aiUnitCostWei : Nat := 100000
def harry_potter_aiMaxCap : Nat := 10000
def harry_potter_aiDecimals : Nat := 9
inductive HarryPotterAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
