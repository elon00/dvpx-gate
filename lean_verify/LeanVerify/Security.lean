import LeanVerify.Invariants
namespace LeanVerify
theorem dvpx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dvpx_gateMint st amt val = none := by
  simp [dvpx_gateMint, hLock]

theorem dvpx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dvpx_gateUnitCostWei) : dvpx_gateMint st amt val = none := by
  unfold dvpx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem dvpx_gate_zero_owner_rejected (st : ContractState) :
    dvpx_gateAcceptOwner st 0 = none := by
  simp [dvpx_gateAcceptOwner]
end LeanVerify
