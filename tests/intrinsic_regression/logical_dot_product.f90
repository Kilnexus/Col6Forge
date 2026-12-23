! { dg-do run }
program logical_dot_product
  implicit none
  logical :: left(4) = [.true., .false., .true., .false.]
  logical :: right(4) = [.false., .true., .false., .true.]
  logical, parameter :: empty(0) = .true.
  if (dot_product(left, right)) stop 1
  right = .true.
  if (.not. dot_product(left, right)) stop 2
  if (dot_product(empty, empty)) stop 3
end program logical_dot_product
