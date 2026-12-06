-- Grounded in planck-length-quantizer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def planck_length_quantizerUnitCostWei : Nat := 100000
def planck_length_quantizerMaxCap : Nat := 10000
def planck_length_quantizerDecimals : Nat := 18
inductive PlanckLengthQuantizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
