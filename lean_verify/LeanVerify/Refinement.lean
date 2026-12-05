import LeanVerify.Correctness
namespace LeanVerify
def geoloc_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (geoloc_runMint geoloc_runInit 2 (2 * geoloc_runUnitCostWei)).isSome = true := by decide
example : geoloc_runMint { geoloc_runInit with locked := 2 } 1 geoloc_runUnitCostWei = none := by decide
example : geoloc_runAcceptOwner geoloc_runInit 0 = none := by decide
end LeanVerify
