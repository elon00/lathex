import LeanVerify.Correctness
namespace LeanVerify
def lathexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lathexMint lathexInit 2 (2 * lathexUnitCostWei)).isSome = true := by decide
example : lathexMint { lathexInit with locked := 2 } 1 lathexUnitCostWei = none := by decide
example : lathexAcceptOwner lathexInit 0 = none := by decide
end LeanVerify
