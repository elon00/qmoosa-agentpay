import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_agentpay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_agentpayMint st amt val = none := by
  simp [qmoosa_agentpayMint, hLock]

theorem qmoosa_agentpay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_agentpayUnitCostWei) : qmoosa_agentpayMint st amt val = none := by
  unfold qmoosa_agentpayMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_agentpay_zero_owner_rejected (st : ContractState) :
    qmoosa_agentpayAcceptOwner st 0 = none := by
  simp [qmoosa_agentpayAcceptOwner]
end LeanVerify
