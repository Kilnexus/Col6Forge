! { dg-do run }
! { dg-options "-fno-range-check" }
program list_read_nonfinite
  implicit none
  character(len=80) :: s
  real :: x
  complex :: z
  integer :: ios
  s = 'nan'
  read(s, *, iostat=ios) x
  if (ios /= 0 .or. .not. isnan(x)) stop 1
  s = '+inf'
  read(s, *, iostat=ios) x
  if (ios /= 0 .or. x <= huge(x)) stop 2
  s = '(-inFinity,4.0)'
  read(s, *, iostat=ios) z
  if (ios /= 0 .or. real(z) >= -huge(x) .or. aimag(z) /= 4.0) stop 3
  s = '(NAN(0x111),0.0)'
  read(s, *, iostat=ios) z
  if (ios /= 0 .or. .not. isnan(real(z))) stop 4
  s = '(+nan(0xFFE),0.0)'
  read(s, *, iostat=ios) z
  if (ios /= 0 .or. .not. isnan(real(z))) stop 5
end program list_read_nonfinite
