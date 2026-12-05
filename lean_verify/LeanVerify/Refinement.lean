import LeanVerify.Correctness
namespace LeanVerify
def mca21_web3_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (mca21_web3_aiExecute mca21_web3_aiInitNode 101 5 true).isSome = true := by decide
example : mca21_web3_aiExecute mca21_web3_aiInitNode 101 5 false = none := by decide
example : mca21_web3_aiExecute { mca21_web3_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
