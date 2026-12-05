import LeanVerify.Invariants
namespace LeanVerify
theorem convictx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : convictx_kitMint st amt val = none := by
  simp [convictx_kitMint, hLock]

theorem convictx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * convictx_kitUnitCostWei) : convictx_kitMint st amt val = none := by
  unfold convictx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem convictx_kit_zero_owner_rejected (st : ContractState) :
    convictx_kitAcceptOwner st 0 = none := by
  simp [convictx_kitAcceptOwner]
end LeanVerify
