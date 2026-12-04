import LeanVerify.Correctness
namespace LeanVerify
def mythrilxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mythrilxMint mythrilxInit 2 (2 * mythrilxUnitCostWei)).isSome = true := by decide
example : mythrilxMint { mythrilxInit with locked := 2 } 1 mythrilxUnitCostWei = none := by decide
example : mythrilxAcceptOwner mythrilxInit 0 = none := by decide
end LeanVerify
