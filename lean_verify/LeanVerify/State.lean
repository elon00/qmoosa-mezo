import LeanVerify.Types
namespace LeanVerify
structure AgentPolicyState where
  maxPerRequestMicro : Nat
  maxDailyMicro : Nat
  spent24hMicro : Nat
  servicePermitted : Bool
  requiresManualOp : Bool
  canAuthorizeTransfer : Bool
  deriving Repr, DecidableEq
end LeanVerify
