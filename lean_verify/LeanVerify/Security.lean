import LeanVerify.Invariants
namespace LeanVerify
theorem mezo_manual_approval_required (p : AgentPolicyState) (amt : Nat)
    (hMan : p.requiresManualOp = true) :
    evaluateSpend p amt != AuthDecision.approved := by
  unfold evaluateSpend
  repeat (first | rfl | split)
  all_goals simp_all

theorem conway_never_escalates_transfer_auth (p p' : AgentPolicyState) (alive c' : Bool) (n : Nat)
    (hIso : conwayIsolated p) (hStep : stepConwayPolicyIsolation p alive n = (p', c')) :
    conwayIsolated p' := by
  unfold stepConwayPolicyIsolation at hStep
  injection hStep with hP _
  rw [← hP]
  exact hIso
end LeanVerify
