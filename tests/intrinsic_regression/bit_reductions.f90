! { dg-do run }
program bit_reductions
  implicit none
  integer :: a(2, 1)
  integer :: z(0)
  logical :: m(0)
  logical :: m2(2, 2)
  a = reshape([35, -74], [2, 1])
  if (iand(35, -74) /= iall(a)) stop 1
  if (iand(35, -74) /= iall(array=[35, -74])) stop 2
  if (any(iand(35, -74) /= iall(a, dim=1))) stop 3
  if (iand(35, -74) /= iall(dim=1, mask=[.true., .true.], array=[35, -74])) stop 4
  if (ior(35, -74) /= iany(a)) stop 5
  if (ieor(35, -74) /= iparity(a)) stop 6
  if (iall(z, m) /= -1) stop 7
  if (iany(z, m) /= 0) stop 8
  if (iparity(z, m) /= 0) stop 9
  m2 = reshape([.true., .false., .true., .false.], [2, 2])
  if (any(iall(reshape([1, 2, 3, 4], [2, 2]), 2, m2) /= [1, -1])) stop 10
end program bit_reductions
