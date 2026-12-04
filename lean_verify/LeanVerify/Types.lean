-- Grounded in talkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def talkxUnitCostWei : Nat := 1
def talkxMaxCap : Nat := 10000
def talkxDecimals : Nat := 9
inductive TalkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
