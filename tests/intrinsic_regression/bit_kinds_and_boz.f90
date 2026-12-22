! { dg-do run }
! { dg-options "-fallow-invalid-boz" }
program bit_kinds_and_boz
  implicit none
  integer(kind=1) :: i1
  integer(kind=2) :: i2
  complex :: z
  i1 = -1_1
  i2 = -1_2
  if (ishft(i1, -1) /= 127) stop 1
  if (ishft(i2, -1) /= 32767) stop 2
  if (ishftc(127_1, 1) /= -2_1) stop 3
  if (ishftc(3, 2, 3) /= 5) stop 4
  if (ishftc(259, 2, 3) /= 261) stop 5
  if (ishftc(ishftc(96_1, 2), -2) /= 96_1) stop 6
  if (merge_bits(b'010101', 1234, 42) /= 1232) stop 7
  if (dshiftl(z'1234', 42, 1) /= 9320) stop 8
  if (dshiftr(z'1234', 42, 1) /= 21) stop 9
  if (dble(z"400921FB54411744") /= 3.1415926535_8) stop 13
  z = complex(z'44444400', 42.0)
  if (real(z) /= 785.0625 .or. aimag(z) /= 42.0) stop 14
end program bit_kinds_and_boz
