import LeanVerify.Correctness
namespace LeanVerify
def plazaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plazaMint plazaInit 2 (2 * plazaUnitCostWei)).isSome = true := by decide
example : plazaMint { plazaInit with locked := 2 } 1 plazaUnitCostWei = none := by decide
example : plazaAcceptOwner plazaInit 0 = none := by decide
end LeanVerify
