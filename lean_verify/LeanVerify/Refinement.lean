import LeanVerify.Correctness
namespace LeanVerify
def resuscInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (resuscMint resuscInit 2 (2 * resuscUnitCostWei)).isSome = true := by decide
example : resuscMint { resuscInit with locked := 2 } 1 resuscUnitCostWei = none := by decide
example : resuscAcceptOwner resuscInit 0 = none := by decide
end LeanVerify
