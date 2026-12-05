import LeanVerify.Correctness
namespace LeanVerify
def vanadInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vanadMint vanadInit 2 (2 * vanadUnitCostWei)).isSome = true := by decide
example : vanadMint { vanadInit with locked := 2 } 1 vanadUnitCostWei = none := by decide
example : vanadAcceptOwner vanadInit 0 = none := by decide
end LeanVerify
