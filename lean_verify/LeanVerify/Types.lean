-- Grounded in phoenix-resurrection-ci (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def phoenix_resurrection_ciUnitCostWei : Nat := 100000
def phoenix_resurrection_ciMaxCap : Nat := 10000
def phoenix_resurrection_ciDecimals : Nat := 18
inductive PhoenixResurrectionCiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
