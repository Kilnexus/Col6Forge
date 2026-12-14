! { dg-do run }
! A strided section is a valid SHIFT source and assignment target.
program p
  implicit none
  real :: a(4, 3), b(4, 3), t(2, 3)
  integer :: i, j
  do j = 1, 3
    do i = 1, 4
      a(i, j) = real(10 * j + i)
    end do
  end do
  t = eoshift(a(1:3:2, :), 1)
  if (any(t /= reshape((/13.0, 0.0, 23.0, 0.0, 33.0, 0.0/), shape(t)))) stop 1
  t = cshift(a(4:1:-2, :), 1, dim=1)
  if (any(t /= reshape((/12.0, 14.0, 22.0, 24.0, 32.0, 34.0/), shape(t)))) stop 2
  b = 0.0
  b(1:3:2, :) = eoshift(a(1:3:2, :), 1, dim=1)
  if (any(b /= reshape((/13.0, 0.0, 0.0, 0.0, 23.0, 0.0, 0.0, 0.0, 33.0, 0.0, 0.0, 0.0/), shape(b)))) stop 3
end program
