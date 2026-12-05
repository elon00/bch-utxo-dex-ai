import LeanVerify.Security
namespace LeanVerify
theorem bch_utxo_dex_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bch_utxo_dex_aiMint st amt val = some st') :
    st'.totalSupply <= bch_utxo_dex_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bch_utxo_dex_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bch_utxo_dex_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bch_utxo_dex_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bch_utxo_dex_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
