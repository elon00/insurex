import LeanVerify.Correctness
namespace LeanVerify
def insurexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (insurexMint insurexInit 2 (2 * insurexUnitCostWei)).isSome = true := by decide
example : insurexMint { insurexInit with locked := 2 } 1 insurexUnitCostWei = none := by decide
example : insurexAcceptOwner insurexInit 0 = none := by decide
end LeanVerify
