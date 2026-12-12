import Mathlib

namespace LyapunovTrace

theorem energyDerivative (s d y z : ℝ) :
    2*d*y*z + 2*(s*y-z)*(s*z-(s*z-d*y)) = 2*d*s*y^2 := by ring

theorem energyEndpoint (l r h : ℝ) (hs : l+r < 0) (hl : l ≤ h) (hr : h ≤ r) :
    (l+r-h)^2 ≤ l^2 := by
  have : 0 ≤ (r-h)*(h-l-(l+r)) := mul_nonneg (by linarith) (by linarith)
  linarith only [show l^2 - (l+r-h)^2 = (r-h)*(h-l-(l+r)) by ring, this]

theorem quotientEndpoint (l r h d : ℝ) (hs : l+r < 0) (hd : 0 < d)
    (hl : l ≤ h) (hr : h ≤ r) :
    (d+(l+r-h)^2)/(-2*d*(l+r)) ≤ (d+l^2)/(-2*d*(l+r)) := by
  apply div_le_div_of_nonneg_right _ (le_of_lt (mul_pos_of_neg_of_neg (by linarith) hs))
  linarith [energyEndpoint l r h hs hl hr]

theorem noInteriorMaximum (f plus minus curvature step : ℝ) (hc : 0 < curvature)
    (he : 0 < step) (hs : plus+minus = 2*f+2*step^2*curvature) :
    f < plus ∨ f < minus := by
  by_contra! h
  have hp : 0 < 2*step^2*curvature := by positivity
  linarith [h.1, h.2]

end LyapunovTrace
