import LeanVerify.Transitions
namespace LeanVerify
def louis_e_brus_aiCurvePrice (supply : Nat) : Nat :=
  louis_e_brus_aiInitialPrice + louis_e_brus_aiSlope * supply
end LeanVerify
