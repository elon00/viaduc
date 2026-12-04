import LeanVerify.Correctness
namespace LeanVerify
def viaducInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (viaducMint viaducInit 2 (2 * viaducUnitCostWei)).isSome = true := by decide
example : viaducMint { viaducInit with locked := 2 } 1 viaducUnitCostWei = none := by decide
example : viaducAcceptOwner viaducInit 0 = none := by decide
end LeanVerify
