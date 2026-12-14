! { dg-do run }
! Zero-sized arrays keep their extent and produce no element access.
program p
  implicit none
  real :: a(1, 0), b(1, 0), c(0)
  a = 0.0
  b = cshift(a, 1)
  if (size(b) /= 0 .or. any(shape(b) /= shape(a))) stop 1
  b = eoshift(a, 2)
  if (size(b) /= 0) stop 2
  c = eoshift(c, 1)
  if (size(c) /= 0) stop 3
end program
