! { dg-do run }
! { dg-options "-fno-range-check" }
program nan_properties
  implicit none
  real :: x, n, pinf, minf, vals(3)
  x = 0.0
  n = x / x
  pinf = 1.0 / x
  minf = -1.0 / x
  if (.not. isnan(n)) stop 1
  if (isnan(x)) stop 2
  if (nearest(pinf, 1.0) /= pinf) stop 3
  if (.not. isnan(nearest(n, 1.0))) stop 4
  vals = n
  if (.not. isnan(maxval(vals))) stop 5
  if (any(maxloc(vals) /= [1])) stop 6
  vals = [n, n, minf]
  if (maxloc(vals, dim=1) /= 3) stop 7
  if (maxval(vals, dim=1) /= minf) stop 8
end program nan_properties
