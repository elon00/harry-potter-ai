import LeanVerify.Correctness
namespace LeanVerify
def harry_potter_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (harry_potter_aiMint harry_potter_aiInit 2 (2 * harry_potter_aiUnitCostWei)).isSome = true := by decide
example : harry_potter_aiMint { harry_potter_aiInit with locked := 2 } 1 harry_potter_aiUnitCostWei = none := by decide
example : harry_potter_aiAcceptOwner harry_potter_aiInit 0 = none := by decide
end LeanVerify
