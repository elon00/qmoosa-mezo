namespace LeanVerify
inductive AuthDecision where
  | approved | rejected | needsManualApproval
  deriving Repr, DecidableEq
end LeanVerify
