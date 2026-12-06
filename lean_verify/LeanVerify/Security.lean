import LeanVerify.Invariants
namespace LeanVerify
theorem louis_e_brus_ai_curve_price_nonzero (supply : Nat) :
    louis_e_brus_aiCurvePrice supply > 0 := by
  unfold louis_e_brus_aiCurvePrice louis_e_brus_aiInitialPrice
  omega

theorem louis_e_brus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : louis_e_brus_aiDisburse st caller amt = none := by
  simp [louis_e_brus_aiDisburse, hAuth]

theorem louis_e_brus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : louis_e_brus_aiDisburse st caller amt = none := by
  unfold louis_e_brus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
