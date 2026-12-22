! { dg-do run }
program array_bounds_components
  implicit none
  type :: box
    integer :: value
  end type box
  type(box) :: items(0:1, 2:3)
  integer :: bounds(2), x(2,3), y(0:1, 4:6)

  items%value = 1
  bounds = lbound(items%value)
  if (any(bounds /= [1, 1])) stop 1
  bounds = ubound(items%value)
  if (any(bounds /= [2, 2])) stop 2

  x = 1
  y = 1
  if (any(lbound(x + y) /= 1)) stop 3
  if (any(ubound(2 * y) /= [2, 3])) stop 4
  if (any(shape(-y) /= [2, 3])) stop 5
end program array_bounds_components
