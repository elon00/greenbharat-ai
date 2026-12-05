-- Grounded in greenbharat-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def greenbharat_aiQuotaCap : Nat := 10000
def greenbharat_aiEpochUnit : Nat := 100000
inductive GreenbharatAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
