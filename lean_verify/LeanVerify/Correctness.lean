import LeanVerify.Security
namespace LeanVerify
theorem approved_spend_within_limits (p : AgentPolicyState) (amt : Nat)
    (hApp : evaluateSpend p amt = AuthDecision.approved) :
    p.servicePermitted = true /\ amt <= p.maxPerRequestMicro /\ p.spent24hMicro + amt <= p.maxDailyMicro := by
  unfold evaluateSpend at hApp
  split at hApp
  · contradiction
  · split at hApp
    · contradiction
    · split at hApp
      · contradiction
      · split at hApp
        · contradiction
        · rename_i hPerm hReq hDay _
          simp only [Bool.not_eq_true'] at hPerm
          have hP : p.servicePermitted = true := by cases h : p.servicePermitted <;> simp_all
          exact ⟨hP, by omega, by omega⟩

theorem conway_b3_s23_birth_exact (n : Nat) :
    stepConwayCell false n = true <-> n = 3 := by
  unfold stepConwayCell
  simp
end LeanVerify
