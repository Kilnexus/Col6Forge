! { dg-do run }
! Rank-1 CSHIFT/EOSHIFT: positive, negative, zero and oversized shifts.
program p
  implicit none
  integer :: a(4), b(4)
  a = (/1, 2, 3, 4/)
  b = cshift(a, 1)
  if (any(b /= (/2, 3, 4, 1/))) stop 1
  b = cshift(a, -1)
  if (any(b /= (/4, 1, 2, 3/))) stop 2
  b = cshift(a, 0)
  if (any(b /= a)) stop 3
  b = cshift(a, 5)
  if (any(b /= (/2, 3, 4, 1/))) stop 4
  b = cshift(a, 4)
  if (any(b /= a)) stop 5
  b = eoshift(a, 1)
  if (any(b /= (/2, 3, 4, 0/))) stop 6
  b = eoshift(a, -1)
  if (any(b /= (/0, 1, 2, 3/))) stop 7
  b = eoshift(a, 9)
  if (any(b /= 0)) stop 8
  b = eoshift(a, -9)
  if (any(b /= 0)) stop 9
  b = eoshift(a, 1, 9)
  if (any(b /= (/2, 3, 4, 9/))) stop 10
  b = eoshift(a, -2, -7)
  if (any(b /= (/-7, -7, 1, 2/))) stop 11
end program
