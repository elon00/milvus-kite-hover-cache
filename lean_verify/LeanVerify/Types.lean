-- Grounded in milvus-kite-hover-cache (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def milvus_kite_hover_cacheUnitCostWei : Nat := 100000
def milvus_kite_hover_cacheMaxCap : Nat := 10000
def milvus_kite_hover_cacheDecimals : Nat := 18
inductive MilvusKiteHoverCacheErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
