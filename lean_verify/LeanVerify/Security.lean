import LeanVerify.Invariants
namespace LeanVerify
theorem milvus_kite_hover_cache_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : milvus_kite_hover_cacheMint st amt val = none := by
  simp [milvus_kite_hover_cacheMint, hLock]

theorem milvus_kite_hover_cache_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * milvus_kite_hover_cacheUnitCostWei) : milvus_kite_hover_cacheMint st amt val = none := by
  unfold milvus_kite_hover_cacheMint
  simp [Nat.not_le_of_lt hUnder]

theorem milvus_kite_hover_cache_zero_owner_rejected (st : ContractState) :
    milvus_kite_hover_cacheAcceptOwner st 0 = none := by
  simp [milvus_kite_hover_cacheAcceptOwner]
end LeanVerify
