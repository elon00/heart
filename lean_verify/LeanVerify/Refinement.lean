import LeanVerify.Correctness
namespace LeanVerify
def heartInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heartMint heartInit 2 (2 * heartUnitCostWei)).isSome = true := by decide
example : heartMint { heartInit with locked := 2 } 1 heartUnitCostWei = none := by decide
example : heartAcceptOwner heartInit 0 = none := by decide
end LeanVerify
