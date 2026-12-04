import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_agentpayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_agentpayMint qmoosa_agentpayInit 2 (2 * qmoosa_agentpayUnitCostWei)).isSome = true := by decide
example : qmoosa_agentpayMint { qmoosa_agentpayInit with locked := 2 } 1 qmoosa_agentpayUnitCostWei = none := by decide
example : qmoosa_agentpayAcceptOwner qmoosa_agentpayInit 0 = none := by decide
end LeanVerify
