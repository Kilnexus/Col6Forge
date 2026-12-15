! { dg-do run }
! A repeated write replaces the record and pads it with blanks; IOSTAT stays 0.
program p
  implicit none
  logical :: a(4), b(2)
  character(40) :: buf
  integer :: ios
  a = [.true., .false., .true., .false.]
  b = [.false., .true.]
  buf = 'zzzzzzzzzzzzzzzzzzzz'
  ios = -1
  write(buf, *, iostat=ios) a
  if (ios /= 0) stop 1
  if (trim(buf) /= " T F T F") stop 2
  buf = ' '
  write(buf, *) b
  if (trim(buf) /= " F T") stop 3
  if (buf(6:10) /= '     ') stop 4
  write(buf, *, iostat=ios) .true.
  if (ios /= 0) stop 5
  if (trim(buf) /= " T") stop 6
end program
