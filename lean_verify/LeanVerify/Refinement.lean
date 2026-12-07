import LeanVerify.Correctness
namespace LeanVerify
def dragon_hoard_treasuryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dragon_hoard_treasuryMint dragon_hoard_treasuryInit 2 (2 * dragon_hoard_treasuryUnitCostWei)).isSome = true := by decide
example : dragon_hoard_treasuryMint { dragon_hoard_treasuryInit with locked := 2 } 1 dragon_hoard_treasuryUnitCostWei = none := by decide
example : dragon_hoard_treasuryAcceptOwner dragon_hoard_treasuryInit 0 = none := by decide
end LeanVerify
