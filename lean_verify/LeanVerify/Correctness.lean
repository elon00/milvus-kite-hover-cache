import LeanVerify.Security
namespace LeanVerify
theorem milvus_kite_hover_cache_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : milvus_kite_hover_cacheMint st amt val = some st') :
    st'.totalSupply <= milvus_kite_hover_cacheMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold milvus_kite_hover_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem milvus_kite_hover_cache_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : milvus_kite_hover_cacheMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold milvus_kite_hover_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
