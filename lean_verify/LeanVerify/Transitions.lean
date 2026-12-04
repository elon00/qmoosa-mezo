import LeanVerify.State
namespace LeanVerify
def evaluateSpend (p : AgentPolicyState) (amtMicro : Nat) : AuthDecision :=
  if !p.servicePermitted then AuthDecision.rejected
  else if amtMicro > p.maxPerRequestMicro then AuthDecision.rejected
  else if p.spent24hMicro + amtMicro > p.maxDailyMicro then AuthDecision.rejected
  else if p.requiresManualOp then AuthDecision.needsManualApproval
  else AuthDecision.approved

def stepConwayCell (alive : Bool) (neighbors : Nat) : Bool :=
  if alive then (neighbors == 2 || neighbors == 3)
  else (neighbors == 3)

def stepConwayPolicyIsolation (p : AgentPolicyState) (alive : Bool) (neighbors : Nat) :
    AgentPolicyState × Bool :=
  (p, stepConwayCell alive neighbors)
end LeanVerify
