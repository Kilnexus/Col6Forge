! { dg-do run }
! { dg-options "-fno-sign-zero" }
program sign_zero_compat
  implicit none
  if (sign(1.0, -0.0) /= 1.0) stop 1
end program sign_zero_compat
