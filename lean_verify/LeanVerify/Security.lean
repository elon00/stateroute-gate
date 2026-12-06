import LeanVerify.Invariants
namespace LeanVerify
theorem stateroute_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stateroute_gateMint st amt val = none := by
  simp [stateroute_gateMint, hLock]

theorem stateroute_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stateroute_gateUnitCostWei) : stateroute_gateMint st amt val = none := by
  unfold stateroute_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem stateroute_gate_zero_owner_rejected (st : ContractState) :
    stateroute_gateAcceptOwner st 0 = none := by
  simp [stateroute_gateAcceptOwner]
end LeanVerify
