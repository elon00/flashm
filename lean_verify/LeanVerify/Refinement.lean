import LeanVerify.Correctness
namespace LeanVerify
def flashmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flashmMint flashmInit 2 (2 * flashmUnitCostWei)).isSome = true := by decide
example : flashmMint { flashmInit with locked := 2 } 1 flashmUnitCostWei = none := by decide
example : flashmAcceptOwner flashmInit 0 = none := by decide
end LeanVerify
