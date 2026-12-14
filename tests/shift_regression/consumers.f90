! { dg-do run }
! The shifted result is consumed by ANY, a procedure actual and I/O-free
! element access after assignment.
program p
  implicit none
  integer :: a(4)
  a = (/1, 2, 3, 4/)
  if (.not. any(cshift(a, 1) == (/2, 3, 4, 1/))) stop 1
  if (any(cshift(a, -1) /= (/4, 1, 2, 3/))) stop 2
  call take(cshift(a, 1))
  call take(eoshift(a, 1, 0))
contains
  subroutine take(x)
    integer :: x(4)
    if (any(x /= (/2, 3, 4, 1/)) .and. any(x /= (/2, 3, 4, 0/))) stop 4
  end subroutine
end program
