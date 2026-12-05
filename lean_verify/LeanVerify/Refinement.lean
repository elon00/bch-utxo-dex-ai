import LeanVerify.Correctness
namespace LeanVerify
def bch_utxo_dex_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_utxo_dex_aiMint bch_utxo_dex_aiInit 2 (2 * bch_utxo_dex_aiUnitCostWei)).isSome = true := by decide
example : bch_utxo_dex_aiMint { bch_utxo_dex_aiInit with locked := 2 } 1 bch_utxo_dex_aiUnitCostWei = none := by decide
example : bch_utxo_dex_aiAcceptOwner bch_utxo_dex_aiInit 0 = none := by decide
end LeanVerify
