import LeanVerify.Correctness
namespace LeanVerify
def avengers_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (avengers_aiMint avengers_aiInit 2 (2 * avengers_aiUnitCostWei)).isSome = true := by decide
example : avengers_aiMint { avengers_aiInit with locked := 2 } 1 avengers_aiUnitCostWei = none := by decide
example : avengers_aiAcceptOwner avengers_aiInit 0 = none := by decide
end LeanVerify
