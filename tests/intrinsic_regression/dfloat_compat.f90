! { dg-do run }
program dfloat_compat
  implicit none
  integer :: value
  value = 10
  if (dfloat(value) /= 10.d0) stop 1
  if (kind(dfloat(value)) /= kind(1.d0)) stop 2
end program dfloat_compat
