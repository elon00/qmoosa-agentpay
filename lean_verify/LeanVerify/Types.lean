-- Grounded in qmoosa-agentpay (contracts/AgentPayPolicy.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_agentpayUnitCostWei : Nat := 100000
def qmoosa_agentpayMaxCap : Nat := 10000
def qmoosa_agentpayDecimals : Nat := 9
inductive QmoosaAgentpayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
