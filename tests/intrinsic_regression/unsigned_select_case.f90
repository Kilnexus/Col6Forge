! { dg-do run }
! { dg-options "-funsigned" }
program unsigned_select_case
  implicit none
  integer :: i
  unsigned :: u
  logical :: seen(-3:3)
  seen = .false.
  do i = -3, 3
    u = uint(i)
    select case (u)
    case (4294967293u)
      seen(i) = .true.
    case (4294967294u)
      seen(i) = .true.
    case (4294967295u)
      seen(i) = .true.
    case (0u)
      seen(i) = .true.
    case (1u)
      seen(i) = .true.
    case (2u)
      seen(i) = .true.
    case (3u)
      seen(i) = .true.
    case default
      error stop 1
    end select
  end do
  if (any(.not. seen)) error stop 2
end program unsigned_select_case
