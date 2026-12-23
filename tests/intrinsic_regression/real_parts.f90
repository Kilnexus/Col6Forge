! { dg-do run }
program real_parts
  implicit none
  real :: x = 3.0
  real(8) :: y = 3.0d0
  if (fraction(x) /= 0.75) stop 1
  if (exponent(x) /= 2) stop 2
  if (scale(fraction(x), exponent(x)) /= x) stop 3
  if (fraction(y) /= 0.75d0) stop 4
  if (exponent(y) /= 2) stop 5
  if (scale(fraction(y), exponent(y)) /= y) stop 6
  if (sign(1.0, -0.0) /= -1.0) stop 7
end program real_parts
