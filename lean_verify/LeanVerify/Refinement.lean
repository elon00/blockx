import LeanVerify.Correctness
namespace LeanVerify
def blockxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blockxMint blockxInit 2 (2 * blockxUnitCostWei)).isSome = true := by decide
example : blockxMint { blockxInit with locked := 2 } 1 blockxUnitCostWei = none := by decide
example : blockxAcceptOwner blockxInit 0 = none := by decide
end LeanVerify
