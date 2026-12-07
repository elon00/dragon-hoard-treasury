import LeanVerify.Invariants
namespace LeanVerify
theorem dragon_hoard_treasury_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dragon_hoard_treasuryMint st amt val = none := by
  simp [dragon_hoard_treasuryMint, hLock]

theorem dragon_hoard_treasury_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dragon_hoard_treasuryUnitCostWei) : dragon_hoard_treasuryMint st amt val = none := by
  unfold dragon_hoard_treasuryMint
  simp [Nat.not_le_of_lt hUnder]

theorem dragon_hoard_treasury_zero_owner_rejected (st : ContractState) :
    dragon_hoard_treasuryAcceptOwner st 0 = none := by
  simp [dragon_hoard_treasuryAcceptOwner]
end LeanVerify
