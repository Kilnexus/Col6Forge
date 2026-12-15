! { dg-do run }
! CHARACTER values begin a list-directed record with a blank too.
program p
  implicit none
  character(32) :: buf
  buf = ' '
  write(buf, *) 'abc'
  if (trim(buf) /= " abc") stop 1
  buf = ' '
  write(buf, *) 'x', 'abc'
  if (trim(buf) /= " x abc") stop 2
end program
