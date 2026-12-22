! { dg-do run }
! { dg-options "-fno-range-check" }
program nonfinite_constants_and_format
  implicit none
  character(len=80) :: s
  real :: x
  x = 0.0
  write(s, *) 1.0 / (-0.0)
  if (trim(adjustl(s)) /= '-Infinity') stop 1
  write(s, *) x / x
  if (trim(adjustl(s)) /= 'NaN') stop 2
  write(s, *) 1.0 / x
  if (trim(adjustl(s)) /= 'Infinity') stop 3
  write(s, *) cmplx(1.0 / x, -1.0 / x)
  if (trim(adjustl(s)) /= '(Inf,-Inf)') stop 4
  if (bge(huge(1_1), 128_1)) stop 6
  if (bge(128_1, 255_1)) stop 7
  if (bge(huge(1_2), 32768_2)) stop 8
  if (bge(huge(1_8), 9223372036854775808_8)) stop 9
end program nonfinite_constants_and_format
