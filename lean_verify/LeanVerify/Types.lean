-- Grounded in dragon-hoard-treasury (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def dragon_hoard_treasuryUnitCostWei : Nat := 100000
def dragon_hoard_treasuryMaxCap : Nat := 10000
def dragon_hoard_treasuryDecimals : Nat := 18
inductive DragonHoardTreasuryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
