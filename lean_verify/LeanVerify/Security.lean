import LeanVerify.Invariants
namespace LeanVerify
theorem talkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : talkxMint st amt val = none := by
  simp [talkxMint, hLock]

theorem talkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * talkxUnitCostWei) : talkxMint st amt val = none := by
  unfold talkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem talkx_zero_owner_rejected (st : ContractState) :
    talkxAcceptOwner st 0 = none := by
  simp [talkxAcceptOwner]
end LeanVerify
