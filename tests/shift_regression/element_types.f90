! { dg-do run }
! Element types: INTEGER (kinds 1/2/4/8), REAL and LOGICAL arrays.
program p
  implicit none
  integer(kind=1) :: i1(3)
  integer(kind=2) :: i2(3)
  integer(kind=8) :: i8(3)
  real :: r(3)
  logical :: l(3)
  i1 = (/1_1, 2_1, 3_1/)
  i2 = cshift(i1, 1_2)
  if (any(i2 /= (/2_2, 3_2, 1_2/))) stop 1
  i8 = eoshift(i1, 1_8, 9_8)
  if (any(i8 /= (/2_8, 3_8, 9_8/))) stop 2
  r = cshift((/1.0, 2.0, 3.0/), -1)
  if (any(r /= (/3.0, 1.0, 2.0/))) stop 3
  l = cshift((/.true., .false., .true./), 1)
  if (l(1) .neqv. .false.) stop 4
  if (l(2) .neqv. .true.) stop 5
  if (l(3) .neqv. .true.) stop 6
end program
