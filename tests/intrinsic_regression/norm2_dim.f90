! { dg-do run }
program norm2_dim
  implicit none
  real :: a(2, 2)
  a = reshape([real :: 1, 2, 3, 4], [2, 2])
  if (any(abs(norm2(a, 1) - [sqrt(5.0), 5.0]) > epsilon(1.0) * 5.0)) stop 1
  if (any(abs(norm2(a, 2) - [sqrt(10.0), sqrt(20.0)]) > epsilon(1.0) * 5.0)) stop 2
  if (abs(norm2([real(8) :: 3.0d0, 4.0d0]) - 5.0d0) > epsilon(1.0d0) * 5.0d0) stop 3
end program norm2_dim
