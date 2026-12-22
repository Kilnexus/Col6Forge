! { dg-do run }
program shape_scalar
  implicit none
  integer :: n
  n = 5
  open(10, status='scratch')
  write(10, *) shape(n)
  close(10)
  if (size(shape(1)) /= 0) stop 1
end program shape_scalar
