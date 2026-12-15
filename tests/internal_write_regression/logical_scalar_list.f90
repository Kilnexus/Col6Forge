! { dg-do run }
! List-directed LOGICAL scalar writes to an internal file.
program p
  implicit none
  character(32) :: buf
  buf = ' '
  write(buf, *) .true.
  if (trim(buf) /= " T") stop 1
  buf = ' '
  write(buf, *) .false.
  if (trim(buf) /= " F") stop 2
  buf = ' '
  write(buf, *) .true., .false.
  if (trim(buf) /= " T F") stop 3
  buf = ' '
  write(buf, *) .false., .false.
  if (trim(buf) /= " F F") stop 4
end program
