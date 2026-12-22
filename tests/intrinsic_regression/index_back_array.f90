! { dg-do run }
program index_back_array
  implicit none
  integer :: z(2)
  z = index('100101', '10', [.false., .true.], kind=4)
  if (z(1) /= 1 .or. z(2) /= 4) stop 1
end program index_back_array
