-- Grounded in bch-utxo-dex-ai (contracts/BCHDEXProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_utxo_dex_aiUnitCostWei : Nat := 100000
def bch_utxo_dex_aiMaxCap : Nat := 10000
def bch_utxo_dex_aiDecimals : Nat := 9
inductive BchUtxoDexAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
