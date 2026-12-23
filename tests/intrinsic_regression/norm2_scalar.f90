! { dg-do run }
program norm2_scalar
  implicit none
  real :: a(3) = [1.0, 2.0, 2.0]
  if (abs(norm2(a) - 3.0) > epsilon(1.0)) stop 1
  if (abs(norm2(a, 1) - 3.0) > epsilon(1.0)) stop 2
end program norm2_scalar
