import LeanVerify.Invariants
namespace LeanVerify
theorem secgate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : secgate_gateMint st amt val = none := by
  simp [secgate_gateMint, hLock]

theorem secgate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * secgate_gateUnitCostWei) : secgate_gateMint st amt val = none := by
  unfold secgate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem secgate_gate_zero_owner_rejected (st : ContractState) :
    secgate_gateAcceptOwner st 0 = none := by
  simp [secgate_gateAcceptOwner]
end LeanVerify
