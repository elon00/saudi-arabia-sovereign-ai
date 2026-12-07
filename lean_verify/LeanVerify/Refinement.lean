import LeanVerify.Correctness
namespace LeanVerify
def saudi_arabia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (saudi_arabia_sovereign_aiExecute saudi_arabia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : saudi_arabia_sovereign_aiExecute saudi_arabia_sovereign_aiInitNode 101 5 false = none := by decide
example : saudi_arabia_sovereign_aiExecute { saudi_arabia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
