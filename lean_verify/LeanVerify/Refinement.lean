import LeanVerify.Correctness
namespace LeanVerify
def qdsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qdsMint qdsInit 2 (2 * qdsUnitCostWei)).isSome = true := by decide
example : qdsMint { qdsInit with locked := 2 } 1 qdsUnitCostWei = none := by decide
example : qdsAcceptOwner qdsInit 0 = none := by decide
end LeanVerify
