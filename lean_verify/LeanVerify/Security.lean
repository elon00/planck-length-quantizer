import LeanVerify.Invariants
namespace LeanVerify
theorem planck_length_quantizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : planck_length_quantizerMint st amt val = none := by
  simp [planck_length_quantizerMint, hLock]

theorem planck_length_quantizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * planck_length_quantizerUnitCostWei) : planck_length_quantizerMint st amt val = none := by
  unfold planck_length_quantizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem planck_length_quantizer_zero_owner_rejected (st : ContractState) :
    planck_length_quantizerAcceptOwner st 0 = none := by
  simp [planck_length_quantizerAcceptOwner]
end LeanVerify
