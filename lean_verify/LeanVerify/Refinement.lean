import LeanVerify.Correctness
namespace LeanVerify
def del_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (del_aiExecute del_aiInitNode 101 5 true).isSome = true := by decide
example : del_aiExecute del_aiInitNode 101 5 false = none := by decide
example : del_aiExecute { del_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
