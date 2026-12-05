-- Grounded in del-ai (server.ts, vite.config.ts, scripts/audit-crypto.mjs, scripts/generate-urs-certificate.ts)
namespace LeanVerify
def del_aiQuotaCap : Nat := 10000
def del_aiEpochUnit : Nat := 100000
inductive DelAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
