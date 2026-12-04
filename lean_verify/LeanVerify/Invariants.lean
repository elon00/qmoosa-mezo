import LeanVerify.Transitions
namespace LeanVerify
def conwayIsolated (p : AgentPolicyState) : Prop :=
  p.canAuthorizeTransfer = false
end LeanVerify
