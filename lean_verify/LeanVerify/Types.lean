-- Grounded in mca21-web3-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def mca21_web3_aiQuotaCap : Nat := 10000
def mca21_web3_aiEpochUnit : Nat := 100000
inductive Mca21Web3AiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
