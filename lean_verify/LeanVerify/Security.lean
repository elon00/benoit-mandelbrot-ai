import LeanVerify.Invariants
namespace LeanVerify
theorem benoit_mandelbrot_ai_curve_price_nonzero (supply : Nat) :
    benoit_mandelbrot_aiCurvePrice supply > 0 := by
  unfold benoit_mandelbrot_aiCurvePrice benoit_mandelbrot_aiInitialPrice
  omega

theorem benoit_mandelbrot_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : benoit_mandelbrot_aiDisburse st caller amt = none := by
  simp [benoit_mandelbrot_aiDisburse, hAuth]

theorem benoit_mandelbrot_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : benoit_mandelbrot_aiDisburse st caller amt = none := by
  unfold benoit_mandelbrot_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
