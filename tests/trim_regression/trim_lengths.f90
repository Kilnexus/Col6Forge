! { dg-do run }
program trim_lengths
  implicit none
  character(len=12) :: s
  character(len=16) :: line
  type :: holder
    character(len=3) :: tag
  end type holder
  type(holder) :: h

  s = 'abc   '
  line = ''
  write(line, '(A,A)') trim(s), 'X'
  if (line /= 'abcX            ') stop 1
  line = ''
  write(line, '(A)') trim(s)
  if (line /= 'abc             ') stop 2
  line = ''
  write(line, *) trim(s)
  if (line /= ' abc            ') stop 3
  line = ''
  write(line, '(A,A)') 'Q', trim(s)
  if (line /= 'Qabc            ') stop 4

  h%tag = 'a'
  line = ''
  write(line, '(A,A)') trim(h%tag), 'X'
  if (line /= 'aX              ') stop 5

  s = 'ab'
  line = ''
  write(line, '(G0,A)') trim(s), 'Y'
  if (line /= 'abY             ') stop 6
end program trim_lengths
