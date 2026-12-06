-- Grounded in tonga-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def tonga_sovereign_aiQuotaCap : Nat := 10000
def tonga_sovereign_aiEpochUnit : Nat := 100000
inductive TongaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
