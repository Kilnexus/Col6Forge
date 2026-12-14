! { dg-do run }
! Rank-2 shift along a run-time DIM with scalar and array shifts.
program p
  implicit none
  real :: a(2, 3), b(2, 3), bnd(3)
  integer :: sh(3), d
  a(1, 1) = 1.0; a(2, 1) = 2.0
  a(1, 2) = 3.0; a(2, 2) = 4.0
  a(1, 3) = 5.0; a(2, 3) = 6.0
  sh = (/1, 1, 1/)
  bnd = (/-1.0, -2.0, -3.0/)
  do d = 1, 2
    b = eoshift(a, 1, dim=d)
    if (d == 1) then
      if (any(b /= reshape((/2.0, 0.0, 4.0, 0.0, 6.0, 0.0/), shape(b)))) stop 1
    else
      if (any(b /= reshape((/3.0, 4.0, 5.0, 6.0, 0.0, 0.0/), shape(b)))) stop 2
    end if
    b = cshift(a, 1, dim=d)
    if (d == 1) then
      if (any(b /= reshape((/2.0, 1.0, 4.0, 3.0, 6.0, 5.0/), shape(b)))) stop 3
    else
      if (any(b /= reshape((/3.0, 4.0, 5.0, 6.0, 1.0, 2.0/), shape(b)))) stop 4
    end if
  end do
  b = eoshift(a, sh, boundary=bnd, dim=1)
  if (any(b /= reshape((/2.0, -1.0, 4.0, -2.0, 6.0, -3.0/), shape(b)))) stop 5
  b = eoshift(a, shift=1, dim=2, boundary=-9.0)
  if (any(b /= reshape((/3.0, 4.0, 5.0, 6.0, -9.0, -9.0/), shape(b)))) stop 6
  a = eoshift(a, 1, dim=2)
  if (any(a /= reshape((/3.0, 4.0, 5.0, 6.0, 0.0, 0.0/), shape(a)))) stop 7
end program
