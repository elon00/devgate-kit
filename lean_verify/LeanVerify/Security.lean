import LeanVerify.Invariants
namespace LeanVerify
theorem devgate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : devgate_kitMint st amt val = none := by
  simp [devgate_kitMint, hLock]

theorem devgate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * devgate_kitUnitCostWei) : devgate_kitMint st amt val = none := by
  unfold devgate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem devgate_kit_zero_owner_rejected (st : ContractState) :
    devgate_kitAcceptOwner st 0 = none := by
  simp [devgate_kitAcceptOwner]
end LeanVerify
