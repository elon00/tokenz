import LeanVerify.Correctness
namespace LeanVerify
def tokenzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tokenzMint tokenzInit 2 (2 * tokenzUnitCostWei)).isSome = true := by decide
example : tokenzMint { tokenzInit with locked := 2 } 1 tokenzUnitCostWei = none := by decide
example : tokenzAcceptOwner tokenzInit 0 = none := by decide
end LeanVerify
