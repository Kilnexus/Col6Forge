! { dg-do run }
! { dg-options "-funsigned" }
program unsigned_and_list_read
  implicit none
  unsigned :: u, v
  unsigned(1) :: u1
  integer :: i, values(6)
  u = 4294967295u
  if (u /= huge(u)) stop 1
  if (mod(u, 4294967281u) /= 14u) stop 2
  u1 = 128u_1
  if (shifta(u1, 1) /= 192u_1) stop 3
  if (shiftl(u1, 1) /= 0u_1) stop 4
  if (shiftr(u1, 1) /= 64u_1) stop 5
  v = not(0u)
  if (v /= u) stop 6
  open(10, status='scratch')
  do i = 1, 6
    write(10, *) i
  end do
  rewind(10)
  do i = 1, 6
    read(10, *) values(i)
  end do
  close(10)
  do i = 1, 6
    if (values(i) /= i) stop 7
  end do
end program unsigned_and_list_read
