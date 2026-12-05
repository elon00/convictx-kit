import LeanVerify.Correctness
namespace LeanVerify
def convictx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (convictx_kitMint convictx_kitInit 2 (2 * convictx_kitUnitCostWei)).isSome = true := by decide
example : convictx_kitMint { convictx_kitInit with locked := 2 } 1 convictx_kitUnitCostWei = none := by decide
example : convictx_kitAcceptOwner convictx_kitInit 0 = none := by decide
end LeanVerify
