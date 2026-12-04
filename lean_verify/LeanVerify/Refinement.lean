import LeanVerify.Correctness
namespace LeanVerify
def defaultMezoPolicy : AgentPolicyState :=
  { maxPerRequestMicro := 10000, maxDailyMicro := 1000000, spent24hMicro := 500000,
    servicePermitted := true, requiresManualOp := false, canAuthorizeTransfer := false }
example : evaluateSpend defaultMezoPolicy 10000 = AuthDecision.approved := by decide
example : evaluateSpend defaultMezoPolicy 10001 = AuthDecision.rejected := by decide
example : stepConwayCell false 3 = true /\ stepConwayCell true 1 = false := by decide
end LeanVerify
