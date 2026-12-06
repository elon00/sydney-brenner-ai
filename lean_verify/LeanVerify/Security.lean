import LeanVerify.Invariants
namespace LeanVerify
theorem sydney_brenner_ai_curve_price_nonzero (supply : Nat) :
    sydney_brenner_aiCurvePrice supply > 0 := by
  unfold sydney_brenner_aiCurvePrice sydney_brenner_aiInitialPrice
  omega

theorem sydney_brenner_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sydney_brenner_aiDisburse st caller amt = none := by
  simp [sydney_brenner_aiDisburse, hAuth]

theorem sydney_brenner_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sydney_brenner_aiDisburse st caller amt = none := by
  unfold sydney_brenner_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
