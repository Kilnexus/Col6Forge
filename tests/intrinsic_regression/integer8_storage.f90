! { dg-do run }
program integer8_storage
  implicit none
  integer(8) :: i, last, first, step, count, unit8, pos
  character(len=20) :: s
  first = 10000000000_8
  last = first * 20 + 200_8
  step = first
  i = first
  count = 0
  do while (i <= last)
    count = count + 1
    i = i + step
  end do
  if (count /= 20_8) stop 1
  i = 4503599627370497_8
  if (i /= 4503599627370497_8) stop 2
  if (int(dnint(4503599627370497.0d0), 8) /= i) stop 3
  i = -1
  call mvbits(1_8, 0, 64, i, 0)
  if (i /= 1) stop 4
  open(newunit=unit8, status='scratch')
  if (unit8 >= 0) stop 5
  write(unit8, '(A)') 'abc'
  inquire(unit8, pos=pos)
  if (pos <= 0) stop 6
  rewind(unit8)
  read(unit8, '(A)') s
  if (trim(s) /= 'abc') stop 7
  close(unit8)
end program integer8_storage
