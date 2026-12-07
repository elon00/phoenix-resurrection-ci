import LeanVerify.Correctness
namespace LeanVerify
def phoenix_resurrection_ciInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (phoenix_resurrection_ciMint phoenix_resurrection_ciInit 2 (2 * phoenix_resurrection_ciUnitCostWei)).isSome = true := by decide
example : phoenix_resurrection_ciMint { phoenix_resurrection_ciInit with locked := 2 } 1 phoenix_resurrection_ciUnitCostWei = none := by decide
example : phoenix_resurrection_ciAcceptOwner phoenix_resurrection_ciInit 0 = none := by decide
end LeanVerify
