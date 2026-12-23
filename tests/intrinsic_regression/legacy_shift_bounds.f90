! { dg-do run }
program legacy_shift_bounds
  implicit none
  if (lshift(-1, 32) /= 0) stop 1
  if (rshift(-1, 32) /= -1) stop 2
  if (ishft(-1, 32) /= 0) stop 3
  if (shifta(-1, 32) /= -1) stop 4
  if (ibits(-1, 0, 32) /= -1) stop 5
  call check(-1)
contains
  subroutine check(n)
    integer(4), intent(in) :: n
    integer, parameter :: bb = bit_size(n)
    if (bb /= 32) stop 6
    if (ishft(n, bb) /= 0) stop 7
    if (rshift(n, bb) /= -1) stop 8
  end subroutine check
end program legacy_shift_bounds
