import LeanVerify.Invariants
namespace LeanVerify
theorem bch_utxo_dex_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_utxo_dex_aiMint st amt val = none := by
  simp [bch_utxo_dex_aiMint, hLock]

theorem bch_utxo_dex_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_utxo_dex_aiUnitCostWei) : bch_utxo_dex_aiMint st amt val = none := by
  unfold bch_utxo_dex_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_utxo_dex_ai_zero_owner_rejected (st : ContractState) :
    bch_utxo_dex_aiAcceptOwner st 0 = none := by
  simp [bch_utxo_dex_aiAcceptOwner]
end LeanVerify
