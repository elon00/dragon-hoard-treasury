import LeanVerify.Transitions
namespace LeanVerify
def dragon_hoard_treasurySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dragon_hoard_treasuryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
