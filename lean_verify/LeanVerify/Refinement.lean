import LeanVerify.Correctness
namespace LeanVerify
def wolverine_indestructible_storeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wolverine_indestructible_storeMint wolverine_indestructible_storeInit 2 (2 * wolverine_indestructible_storeUnitCostWei)).isSome = true := by decide
example : wolverine_indestructible_storeMint { wolverine_indestructible_storeInit with locked := 2 } 1 wolverine_indestructible_storeUnitCostWei = none := by decide
example : wolverine_indestructible_storeAcceptOwner wolverine_indestructible_storeInit 0 = none := by decide
end LeanVerify
