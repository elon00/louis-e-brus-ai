import LeanVerify.Correctness
namespace LeanVerify
def louis_e_brus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (louis_e_brus_aiDisburse louis_e_brus_aiInitReserve 7 200).isSome = true := by decide
example : louis_e_brus_aiDisburse louis_e_brus_aiInitReserve 9 200 = none := by decide
example : louis_e_brus_aiDisburse louis_e_brus_aiInitReserve 7 600 = none := by decide
end LeanVerify
