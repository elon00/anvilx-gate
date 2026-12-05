import LeanVerify.Invariants
namespace LeanVerify
theorem anvilx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anvilx_gateMint st amt val = none := by
  simp [anvilx_gateMint, hLock]

theorem anvilx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anvilx_gateUnitCostWei) : anvilx_gateMint st amt val = none := by
  unfold anvilx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem anvilx_gate_zero_owner_rejected (st : ContractState) :
    anvilx_gateAcceptOwner st 0 = none := by
  simp [anvilx_gateAcceptOwner]
end LeanVerify
