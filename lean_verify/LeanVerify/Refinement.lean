import LeanVerify.Correctness
namespace LeanVerify
def planck_length_quantizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (planck_length_quantizerMint planck_length_quantizerInit 2 (2 * planck_length_quantizerUnitCostWei)).isSome = true := by decide
example : planck_length_quantizerMint { planck_length_quantizerInit with locked := 2 } 1 planck_length_quantizerUnitCostWei = none := by decide
example : planck_length_quantizerAcceptOwner planck_length_quantizerInit 0 = none := by decide
end LeanVerify
