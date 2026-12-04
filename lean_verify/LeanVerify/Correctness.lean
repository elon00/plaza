import LeanVerify.Security
namespace LeanVerify
theorem plaza_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : plazaMint st amt val = some st') :
    st'.totalSupply <= plazaMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold plazaMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem plaza_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : plazaMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold plazaMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
