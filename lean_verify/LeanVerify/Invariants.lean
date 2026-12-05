import LeanVerify.Transitions
namespace LeanVerify
def benoit_mandelbrot_aiCurvePrice (supply : Nat) : Nat :=
  benoit_mandelbrot_aiInitialPrice + benoit_mandelbrot_aiSlope * supply
end LeanVerify
