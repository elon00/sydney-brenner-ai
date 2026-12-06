import LeanVerify.Transitions
namespace LeanVerify
def sydney_brenner_aiCurvePrice (supply : Nat) : Nat :=
  sydney_brenner_aiInitialPrice + sydney_brenner_aiSlope * supply
end LeanVerify
