import LeanVerify.Transitions
namespace LeanVerify
def bch_utxo_dex_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_utxo_dex_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
