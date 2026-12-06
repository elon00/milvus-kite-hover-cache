import LeanVerify.Correctness
namespace LeanVerify
def milvus_kite_hover_cacheInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (milvus_kite_hover_cacheMint milvus_kite_hover_cacheInit 2 (2 * milvus_kite_hover_cacheUnitCostWei)).isSome = true := by decide
example : milvus_kite_hover_cacheMint { milvus_kite_hover_cacheInit with locked := 2 } 1 milvus_kite_hover_cacheUnitCostWei = none := by decide
example : milvus_kite_hover_cacheAcceptOwner milvus_kite_hover_cacheInit 0 = none := by decide
end LeanVerify
