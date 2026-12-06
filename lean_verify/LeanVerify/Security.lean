import LeanVerify.Invariants
namespace LeanVerify
theorem solaris_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solaris_gateMint st amt val = none := by
  simp [solaris_gateMint, hLock]

theorem solaris_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solaris_gateUnitCostWei) : solaris_gateMint st amt val = none := by
  unfold solaris_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem solaris_gate_zero_owner_rejected (st : ContractState) :
    solaris_gateAcceptOwner st 0 = none := by
  simp [solaris_gateAcceptOwner]
end LeanVerify
