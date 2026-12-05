import LeanVerify.Correctness
namespace LeanVerify
def benoit_mandelbrot_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (benoit_mandelbrot_aiDisburse benoit_mandelbrot_aiInitReserve 7 200).isSome = true := by decide
example : benoit_mandelbrot_aiDisburse benoit_mandelbrot_aiInitReserve 9 200 = none := by decide
example : benoit_mandelbrot_aiDisburse benoit_mandelbrot_aiInitReserve 7 600 = none := by decide
end LeanVerify
