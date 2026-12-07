import LeanVerify.Invariants
namespace LeanVerify
theorem wolverine_indestructible_store_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wolverine_indestructible_storeMint st amt val = none := by
  simp [wolverine_indestructible_storeMint, hLock]

theorem wolverine_indestructible_store_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wolverine_indestructible_storeUnitCostWei) : wolverine_indestructible_storeMint st amt val = none := by
  unfold wolverine_indestructible_storeMint
  simp [Nat.not_le_of_lt hUnder]

theorem wolverine_indestructible_store_zero_owner_rejected (st : ContractState) :
    wolverine_indestructible_storeAcceptOwner st 0 = none := by
  simp [wolverine_indestructible_storeAcceptOwner]
end LeanVerify
