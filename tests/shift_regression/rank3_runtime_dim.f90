! { dg-do run }
! Rank-3 shift along every DIM, plus a zero-boundary default.
program p
  implicit none
  real :: a(2, 2, 2), b(2, 2, 2)
  integer :: d
  a(1, 1, 1) = 1.0; a(2, 1, 1) = 2.0
  a(1, 2, 1) = 3.0; a(2, 2, 1) = 4.0
  a(1, 1, 2) = 5.0; a(2, 1, 2) = 6.0
  a(1, 2, 2) = 7.0; a(2, 2, 2) = 8.0
  do d = 1, 3
    b = eoshift(a, 1, dim=d)
    if (d == 1) then
      if (any(b /= reshape((/2.0, 0.0, 4.0, 0.0, 6.0, 0.0, 8.0, 0.0/), shape(b)))) stop 1
    else if (d == 2) then
      if (any(b /= reshape((/3.0, 4.0, 0.0, 0.0, 7.0, 8.0, 0.0, 0.0/), shape(b)))) stop 2
    else
      if (any(b /= reshape((/5.0, 6.0, 7.0, 8.0, 0.0, 0.0, 0.0, 0.0/), shape(b)))) stop 3
    end if
    b = cshift(a, -1, dim=d)
    if (d == 3) then
      if (any(b /= reshape((/5.0, 6.0, 7.0, 8.0, 1.0, 2.0, 3.0, 4.0/), shape(b)))) stop 4
    end if
  end do
end program
