import LeanVerify.Security
namespace LeanVerify
theorem dragon_hoard_treasury_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dragon_hoard_treasuryMint st amt val = some st') :
    st'.totalSupply <= dragon_hoard_treasuryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dragon_hoard_treasuryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dragon_hoard_treasury_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dragon_hoard_treasuryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dragon_hoard_treasuryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
