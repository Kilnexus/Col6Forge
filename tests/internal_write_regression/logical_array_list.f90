! { dg-do run }
! List-directed LOGICAL arrays and sections to an internal file.
program p
  implicit none
  logical :: lotto(4), m(2, 2)
  character(32) :: buf
  lotto = [.false., .true., .false., .true.]
  buf = ' '
  write(buf, *) lotto
  if (trim(buf) /= " F T F T") stop 1
  buf = ' '
  write(buf, *) lotto(2:3)
  if (trim(buf) /= " T F") stop 2
  buf = ' '
  write(buf, *) lotto(1:4:2)
  if (trim(buf) /= " F F") stop 3
  m(1, 1) = .false.; m(2, 1) = .true.
  m(1, 2) = .true.; m(2, 2) = .false.
  buf = ' '
  write(buf, *) m(:, 1)
  if (trim(buf) /= " F T") stop 4
  buf = ' '
  write(buf, *) m
  if (trim(buf) /= " F T T F") stop 5
end program
